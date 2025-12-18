package servlet;

import dao.CartDao;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/updateCart")
public class UpdateCartServlet extends HttpServlet {

    private final CartDao cartDao = new CartDao();

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        HttpSession session = req.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        int pid = Integer.parseInt(req.getParameter("pid"));
        int qty = Integer.parseInt(req.getParameter("qty"));

        if (qty <= 0) {
            // 数量为 0 → 删除
            cartDao.delete(userId, pid);
        } else {
            cartDao.updateQuantity(userId, pid, qty);
        }

        resp.sendRedirect(req.getContextPath() + "/cartList");
    }
}

