package servlet;

import dao.CartDao;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    private final CartDao cartDao = new CartDao();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String action = request.getParameter("action");
        int productId = Integer.parseInt(request.getParameter("pid"));

        // ========= 加入购物车 =========
        if ("add".equals(action)) {
            int qty = Integer.parseInt(request.getParameter("qty"));

            Integer oldQty = cartDao.findQuantity(userId, productId);
            if (oldQty == null) {
                // 不存在 → 新增
                cartDao.insert(userId, productId, qty);
            } else {
                // 已存在 → 累加
                cartDao.update(userId, productId, oldQty + qty);
            }

            response.sendRedirect(request.getContextPath() + "/cartList");
            return;
        }

        // ========= 删除 =========
        if ("delete".equals(action)) {
            cartDao.delete(userId, productId);
        }

        // ========= 修改数量 =========
        if ("update".equals(action)) {
            int qty = Integer.parseInt(request.getParameter("qty"));
            if (qty < 1) qty = 1;
            cartDao.updateQuantity(userId, productId, qty);
        }

        response.sendRedirect(request.getContextPath() + "/cartList");
    }
}
