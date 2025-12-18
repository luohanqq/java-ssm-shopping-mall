package controller;

import entity.Product;
import service.ProductService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.List;

@Controller
public class ProductController {

    @Resource
    private ProductService productService;

    @GetMapping("/productList")
    public String productList(@RequestParam(defaultValue="0") int cid,
                              @RequestParam(required=false) String sort,
                              Model model) {
        List<Product> list = productService.list(cid, sort);
        model.addAttribute("productList", list);
        model.addAttribute("cid", cid);
        model.addAttribute("sort", sort);
        return "product_list"; // 对应 product_list.jsp
    }
}
