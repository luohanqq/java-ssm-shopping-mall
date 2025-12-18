package servlet;

import dao.ProductDao;
import entity.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/productList")
public class ProductListServlet extends HttpServlet {

    private final ProductDao productDao = new ProductDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        // 1) 读参数
        int cid = 0;
        String cidStr = req.getParameter("cid");
        if (cidStr != null && cidStr.trim().length() > 0) {
            try { cid = Integer.parseInt(cidStr.trim()); } catch (Exception ignored) {}
        }

        String sort = req.getParameter("sort"); // asc/desc

        // 2) 查数据
        List<Product> productList = productDao.findByCategory(cid, sort);

        // 3) 传给 JSP
        req.setAttribute("productList", productList);
        req.setAttribute("cid", cid);
        req.setAttribute("sort", sort);

        // 4) 转发
        req.getRequestDispatcher("/product_list.jsp").forward(req, resp);
    }
}
