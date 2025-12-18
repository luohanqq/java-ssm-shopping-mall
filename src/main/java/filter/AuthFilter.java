package filter;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest req, ServletResponse resp, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) resp;

        String uri = request.getRequestURI();
        String ctx = request.getContextPath();

        if (uri.startsWith(ctx + "/static/")) {
            chain.doFilter(req, resp);
            return;
        }


        // 放行：登录/注册相关 + 静态资源
        if (uri.endsWith("login.jsp") || uri.endsWith("/login")
                || uri.endsWith("register.jsp") || uri.endsWith("/register")
                || uri.contains("/static/")
                || uri.contains("generateStaticProduct")
                || uri.contains("static_product_list.html")
                || uri.contains("/orderList")   // 顺便，订单列表一般也要登录后才能看，可不加
        ) {
            chain.doFilter(req, resp);
            return;
        }

        HttpSession session = request.getSession(false);
        Object user = (session == null) ? null : session.getAttribute("loginUser");

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        if (uri.endsWith("/logout")) {
            chain.doFilter(req, resp);
            return;
        }

        chain.doFilter(req, resp);
    }
}
