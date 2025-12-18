package servlet;

import entity.Order;
import entity.OrderItem;
import util.DBUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/orderList")
public class OrderListServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        HttpSession session = req.getSession();
        Integer userId = (Integer) session.getAttribute("userId");
        if (userId == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        // 联表查询：订单 + 订单项（一次查完，Java里分组）
        String sql =
                "SELECT o.order_id, o.user_id, o.total_amount, o.create_time, o.status, " +
                        "       oi.item_id, oi.product_id, oi.product_name, oi.quantity, oi.price " +
                        "FROM `order` o " +
                        "LEFT JOIN order_item oi ON o.order_id = oi.order_id " +
                        "WHERE o.user_id = ? " +
                        "ORDER BY o.create_time DESC, oi.item_id ASC";

        Map<String, Order> map = new LinkedHashMap<>();

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    String orderId = rs.getString("order_id");

                    Order order = map.get(orderId);
                    if (order == null) {
                        order = new Order();
                        order.setOrderId(orderId);
                        order.setUserId(rs.getInt("user_id"));
                        order.setTotalAmount(rs.getBigDecimal("total_amount"));
                        order.setCreateTime(rs.getTimestamp("create_time"));
                        order.setStatus(rs.getString("status"));
                        map.put(orderId, order);
                    }

                    int itemId = rs.getInt("item_id");
                    if (!rs.wasNull()) {
                        OrderItem item = new OrderItem();
                        item.setItemId(itemId);
                        item.setOrderId(orderId);
                        item.setProductId(rs.getInt("product_id"));
                        item.setProductName(rs.getString("product_name"));
                        item.setQuantity(rs.getInt("quantity"));
                        item.setPrice(rs.getBigDecimal("price"));
                        order.getItems().add(item);
                    }
                }
            }

        } catch (Exception e) {
            throw new ServletException(e);
        }

        List<Order> orderList = new ArrayList<>(map.values());
        req.setAttribute("orderList", orderList);
        req.getRequestDispatcher("/order_list.jsp").forward(req, resp);
    }
}
