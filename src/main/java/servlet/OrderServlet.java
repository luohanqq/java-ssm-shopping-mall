package servlet;

import util.DBUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.*;
import java.util.*;
import java.util.stream.Collectors;

@WebServlet("/order")
public class OrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        HttpSession session = req.getSession();
        Integer userId = (Integer) session.getAttribute("userId");
        if (userId == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        String action = req.getParameter("action");
        if (action == null) action = "create";

        if (!"create".equals(action)) {
            resp.sendRedirect(req.getContextPath() + "/cartList");
            return;
        }

        // 选中的商品pid列表：逗号分隔
        String pidsStr = req.getParameter("pids");
        if (pidsStr == null || pidsStr.trim().isEmpty()) {
            req.setAttribute("msg", "请先选择要结算的商品");
            req.getRequestDispatcher("/cartList").forward(req, resp);
            return;
        }

        List<Integer> pids = Arrays.stream(pidsStr.split(","))
                .map(String::trim)
                .filter(s -> !s.isEmpty())
                .map(Integer::parseInt)
                .distinct()
                .collect(Collectors.toList());

        if (pids.isEmpty()) {
            req.setAttribute("msg", "请先选择要结算的商品");
            req.getRequestDispatcher("/cartList").forward(req, resp);
            return;
        }

        String orderId = UUID.randomUUID().toString().replace("-", "");

        Connection conn = null;
        try {
            conn = DBUtil.getConnection();
            conn.setAutoCommit(false);

            // 1) 读取购物车选中商品（从 cart 表取数量，再 join product 取价格/库存/名称）
            // 动态拼接 IN (?, ?, ?)
            String inSql = pids.stream().map(x -> "?").collect(Collectors.joining(","));
            String querySql =
                    "SELECT c.product_id, c.quantity, p.product_name, p.price, p.stock " +
                            "FROM cart c JOIN product p ON c.product_id=p.product_id " +
                            "WHERE c.user_id=? AND c.product_id IN (" + inSql + ")";

            List<ItemRow> rows = new ArrayList<>();
            try (PreparedStatement ps = conn.prepareStatement(querySql)) {
                int idx = 1;
                ps.setInt(idx++, userId);
                for (Integer pid : pids) ps.setInt(idx++, pid);

                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        ItemRow r = new ItemRow();
                        r.productId = rs.getInt("product_id");
                        r.qty = rs.getInt("quantity");
                        r.name = rs.getString("product_name");
                        r.price = rs.getBigDecimal("price");
                        r.stock = rs.getInt("stock");
                        rows.add(r);
                    }
                }
            }

            if (rows.isEmpty()) {
                conn.rollback();
                req.setAttribute("msg", "购物车中没有可结算的商品");
                req.getRequestDispatcher("/cartList").forward(req, resp);
                return;
            }

            // 2) 校验库存 + 计算总金额
            BigDecimal total = BigDecimal.ZERO;
            for (ItemRow r : rows) {
                if (r.qty <= 0) continue;
                if (r.stock < r.qty) {
                    conn.rollback();
                    req.setAttribute("msg", "库存不足：" + r.name + "（库存 " + r.stock + "）");
                    req.getRequestDispatcher("/cartList").forward(req, resp);
                    return;
                }
                total = total.add(r.price.multiply(new BigDecimal(r.qty)));
            }

            // 3) 插入订单表
            String insertOrderSql =
                    "INSERT INTO `order`(order_id, user_id, total_amount, status) VALUES(?,?,?,?)";
            try (PreparedStatement ps = conn.prepareStatement(insertOrderSql)) {
                ps.setString(1, orderId);
                ps.setInt(2, userId);
                ps.setBigDecimal(3, total);
                ps.setString(4, "已下单");
                ps.executeUpdate();
            }

            // 4) 批量插入订单项
            String insertItemSql =
                    "INSERT INTO order_item(order_id, product_id, product_name, quantity, price) VALUES(?,?,?,?,?)";
            try (PreparedStatement ps = conn.prepareStatement(insertItemSql)) {
                for (ItemRow r : rows) {
                    ps.setString(1, orderId);
                    ps.setInt(2, r.productId);
                    ps.setString(3, r.name);
                    ps.setInt(4, r.qty);
                    ps.setBigDecimal(5, r.price);
                    ps.addBatch();
                }
                ps.executeBatch();
            }

            // 5) 扣减库存
            String updateStockSql = "UPDATE product SET stock = stock - ? WHERE product_id=? AND stock >= ?";
            try (PreparedStatement ps = conn.prepareStatement(updateStockSql)) {
                for (ItemRow r : rows) {
                    ps.setInt(1, r.qty);
                    ps.setInt(2, r.productId);
                    ps.setInt(3, r.qty);
                    ps.addBatch();
                }
                ps.executeBatch();
            }

            // 6) 删除已结算购物车商品
            String deleteCartSql =
                    "DELETE FROM cart WHERE user_id=? AND product_id IN (" + inSql + ")";
            try (PreparedStatement ps = conn.prepareStatement(deleteCartSql)) {
                int idx = 1;
                ps.setInt(idx++, userId);
                for (Integer pid : pids) ps.setInt(idx++, pid);
                ps.executeUpdate();
            }

            conn.commit();

            // 下单成功：跳到成功页（你也可以改成跳订单列表）
            req.setAttribute("orderId", orderId);
            req.setAttribute("totalAmount", total);
            req.getRequestDispatcher("/order_success.jsp").forward(req, resp);

        } catch (Exception e) {
            try { if (conn != null) conn.rollback(); } catch (Exception ignored) {}
            throw new ServletException(e);
        } finally {
            try { if (conn != null) conn.close(); } catch (Exception ignored) {}
        }
    }

    // 内部临时结构：不需要单独建类
    static class ItemRow {
        int productId;
        int qty;
        String name;
        BigDecimal price;
        int stock;
    }
}
