package servlet;

import util.DBUtil;
import util.MD5Util;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String md5Pwd = MD5Util.md5(password);

        String sql = "SELECT id, username FROM user WHERE username=? AND password=? LIMIT 1";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, username);
            ps.setString(2, md5Pwd);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                HttpSession session = request.getSession();

                session.setAttribute("loginUser", rs.getString("username"));
                session.setAttribute("userId", rs.getInt("id"));   // ★ 新增这一行

                response.sendRedirect(request.getContextPath() + "/category");
            }
            else {
                request.setAttribute("msg", "用户名或密码错误");
                request.getRequestDispatcher("/category").forward(request, response);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
