package servlet;

import util.DBUtil;
import util.MD5Util;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ✅ 中文乱码处理
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");

        if (username == null || username.trim().isEmpty() || password == null || password.isEmpty()) {
            request.setAttribute("msg", "用户名和密码不能为空");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        String checkSql = "SELECT 1 FROM user WHERE username=? LIMIT 1";
        String insertSql = "INSERT INTO user(username,password,phone) VALUES (?,?,?)";

        try (Connection conn = DBUtil.getConnection()) {

            // 1) 用户名唯一性校验
            try (PreparedStatement ps = conn.prepareStatement(checkSql)) {
                ps.setString(1, username);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    request.setAttribute("msg", "用户名已存在");
                    request.getRequestDispatcher("/register.jsp").forward(request, response);
                    return;
                }
            }

            // 2) MD5 加密
            String md5Pwd = MD5Util.md5(password);

            // 3) 写入数据库
            try (PreparedStatement ps = conn.prepareStatement(insertSql)) {
                ps.setString(1, username);
                ps.setString(2, md5Pwd);
                ps.setString(3, phone);
                ps.executeUpdate();
            }

            // 4) 注册成功跳登录
            response.sendRedirect(request.getContextPath() + "/login.jsp");

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
