package controller;

import entity.Product;
import service.ProductService;
import util.StaticPageUtil;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.util.*;

@Controller
public class StaticPageController {

    @Resource
    private ProductService productService;

    @GetMapping("/generateStaticProduct")
    public void generate(HttpServletRequest req, HttpServletResponse resp) throws Exception {

        resp.setContentType("text/plain;charset=UTF-8");

        try {
            // 1) 查商品（如果这里卡住，说明 DB/SSM 查询有问题）
            List<Product> productList = productService.list(0, null);

            Map<String, Object> data = new HashMap<>();
            data.put("productList", productList);

            // 2) 生成到“当前部署的 Web 根目录”
            // 生成后的文件位置：.../untitled2_war_exploded/static_product_list.html
            String realPath = req.getServletContext().getRealPath("/static_product_list.html");

            StaticPageUtil.generate("product_list.ftl", data, realPath);

            resp.getWriter().println("OK: 静态页已生成");
            resp.getWriter().println("路径: " + realPath);
            resp.getWriter().println("访问: " + req.getContextPath() + "/static_product_list.html");

        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().println("FAIL: 生成失败（看控制台错误栈）");
            resp.getWriter().println("错误: " + e.getMessage());
        }
    }
}
