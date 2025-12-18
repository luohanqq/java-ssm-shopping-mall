package servlet;

import dao.ProductDao;
import entity.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/productDetail")
public class ProductDetailServlet extends HttpServlet {

    private final ProductDao productDao = new ProductDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int pid = 0;
        String pidStr = req.getParameter("pid");
        if (pidStr != null && pidStr.trim().length() > 0) {
            try { pid = Integer.parseInt(pidStr.trim()); } catch (Exception ignored) {}
        }

        if (pid <= 0) {
            resp.sendRedirect(req.getContextPath() + "/productList?cid=0");
            return;
        }

        Product product = productDao.findById(pid);
        if (product == null) {
            resp.sendRedirect(req.getContextPath() + "/productList?cid=0");
            return;
        }

        req.setAttribute("product", product);
        req.getRequestDispatcher("/product_detail.jsp").forward(req, resp);
    }
}
