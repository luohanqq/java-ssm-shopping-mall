package servlet;

import dao.CategoryDao;
import entity.Category;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/category")
public class CategoryServlet extends HttpServlet {

    private final CategoryDao categoryDao = new CategoryDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Category> list = categoryDao.findAll();

        // 放到 request 里，让 JSP 能拿到
        req.setAttribute("categoryList", list);

        // 转发到首页（你现在首页叫 index.jsp）
        req.getRequestDispatcher("/index.jsp").forward(req, resp);
    }
}
