package servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/member")
public class MemberServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        Object user = session == null ? null : session.getAttribute("loginUser");

        request.setAttribute("memberName", user == null ? "游客会员" : user.toString());
        request.setAttribute("memberLevel", user == null ? "体验会员" : "黑金会员");
        request.setAttribute("memberPoints", user == null ? 680 : 2680);
        request.setAttribute("growthValue", user == null ? 36 : 68);
        request.getRequestDispatcher("/member.jsp").forward(request, response);
    }
}
