package mapper;

import entity.Product;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface ProductMapper {
    List<Product> listByCid(@Param("cid") int cid, @Param("sort") String sort);
}
