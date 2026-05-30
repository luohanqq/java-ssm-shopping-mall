package service;

import entity.Product;
import mapper.ProductMapper;
import org.junit.Before;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.MockitoJUnitRunner;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

import static org.junit.Assert.*;
import static org.mockito.Mockito.*;

/**
 * ProductService 单元测试
 * 使用 Mockito 模拟 ProductMapper 依赖，隔离测试 Service 层逻辑
 */
@RunWith(MockitoJUnitRunner.class)
public class ProductServiceTest {

    @Mock
    private ProductMapper productMapper;

    @InjectMocks
    private ProductService productService;

    private List<Product> mockProducts;

    @Before
    public void setUp() {
        mockProducts = new ArrayList<>();

        Product p1 = new Product();
        p1.setProductId(1);
        p1.setCategoryId(1);
        p1.setProductName("iPhone 15");
        p1.setPrice(new BigDecimal("5999.00"));
        p1.setStock(50);
        p1.setCategoryName("电子产品");

        Product p2 = new Product();
        p2.setProductId(2);
        p2.setCategoryId(1);
        p2.setProductName("iPad Air");
        p2.setPrice(new BigDecimal("4399.00"));
        p2.setStock(30);
        p2.setCategoryName("电子产品");

        mockProducts.add(p1);
        mockProducts.add(p2);
    }

    @Test
    public void testListWithValidCategoryAndSort() {
        when(productMapper.listByCid(1, "desc")).thenReturn(mockProducts);

        List<Product> result = productService.list(1, "desc");

        assertNotNull(result);
        assertEquals(2, result.size());
        assertEquals("iPhone 15", result.get(0).getProductName());
        assertEquals("iPad Air", result.get(1).getProductName());
        verify(productMapper, times(1)).listByCid(1, "desc");
    }

    @Test
    public void testListWithZeroCategoryReturnsAll() {
        when(productMapper.listByCid(0, null)).thenReturn(mockProducts);

        List<Product> result = productService.list(0, null);

        assertNotNull(result);
        assertEquals(2, result.size());
        verify(productMapper).listByCid(0, null);
    }

    @Test
    public void testListReturnsEmptyWhenNoProducts() {
        when(productMapper.listByCid(999, "asc")).thenReturn(Collections.emptyList());

        List<Product> result = productService.list(999, "asc");

        assertNotNull(result);
        assertTrue(result.isEmpty());
        verify(productMapper).listByCid(999, "asc");
    }

    @Test
    public void testListWithNullSort() {
        when(productMapper.listByCid(1, null)).thenReturn(mockProducts);

        List<Product> result = productService.list(1, null);

        assertNotNull(result);
        assertEquals(2, result.size());
        verify(productMapper).listByCid(1, null);
    }

    @Test
    public void testListWithAscSort() {
        when(productMapper.listByCid(1, "asc")).thenReturn(mockProducts);

        List<Product> result = productService.list(1, "asc");

        assertNotNull(result);
        assertEquals(2, result.size());
        verify(productMapper).listByCid(1, "asc");
    }

    @Test
    public void testListMapperCalledOnce() {
        when(productMapper.listByCid(1, "desc")).thenReturn(mockProducts);

        productService.list(1, "desc");
        productService.list(1, "desc");

        verify(productMapper, times(2)).listByCid(1, "desc");
    }

    @Test
    public void testListWithSingleProduct() {
        List<Product> singleList = new ArrayList<>();
        Product p = new Product();
        p.setProductId(100);
        p.setProductName("单个商品");
        p.setPrice(new BigDecimal("19.90"));
        singleList.add(p);

        when(productMapper.listByCid(5, "asc")).thenReturn(singleList);

        List<Product> result = productService.list(5, "asc");

        assertEquals(1, result.size());
        assertEquals("单个商品", result.get(0).getProductName());
    }

    @Test
    public void testListDelegatesDirectlyToMapper() {
        // 验证 ProductService 的 list 方法直接委托给 productMapper.listByCid
        List<Product> expected = mockProducts;
        when(productMapper.listByCid(2, "desc")).thenReturn(expected);

        List<Product> result = productService.list(2, "desc");

        // 结果应该是同一个引用（直接委托）
        assertSame(expected, result);
    }
}
