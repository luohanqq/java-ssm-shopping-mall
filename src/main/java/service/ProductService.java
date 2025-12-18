package service;

import entity.Product;
import mapper.ProductMapper;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.List;

@Service
public class ProductService {
    @Resource
    private ProductMapper productMapper;

    public List<Product> list(int cid, String sort) {
        return productMapper.listByCid(cid, sort);
    }
}
