package servlet;

import dao.CartDao;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/deleteCart")
public class DeleteCartServlet extends HttpServlet {

    private final CartDao cartDao = new CartDao();

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        HttpSession session = req.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        int pid = Integer.parseInt(req.getParameter("pid"));
        cartDao.delete(userId, pid);

        resp.sendRedirect(req.getContextPath() + "/cartList");
    }
}

