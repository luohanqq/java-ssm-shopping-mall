package entity;

import org.junit.Before;
import org.junit.Test;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.math.BigDecimal;

import static org.junit.Assert.*;

public class ProductTest {

    private Product product;

    @Before
    public void setUp() {
        product = new Product();
        product.setProductId(1);
        product.setCategoryId(2);
        product.setProductName("测试商品");
        product.setPrice(new BigDecimal("99.90"));
        product.setStock(100);
        product.setImagePath("/images/test.png");
        product.setCategoryName("电子产品");
    }

    @Test
    public void testGetAndSetProductId() {
        assertEquals(Integer.valueOf(1), product.getProductId());
        product.setProductId(99);
        assertEquals(Integer.valueOf(99), product.getProductId());
    }

    @Test
    public void testGetAndSetCategoryId() {
        assertEquals(Integer.valueOf(2), product.getCategoryId());
        product.setCategoryId(5);
        assertEquals(Integer.valueOf(5), product.getCategoryId());
    }

    @Test
    public void testGetAndSetProductName() {
        assertEquals("测试商品", product.getProductName());
        product.setProductName("新商品名");
        assertEquals("新商品名", product.getProductName());
    }

    @Test
    public void testGetAndSetPrice() {
        assertEquals(0, new BigDecimal("99.90").compareTo(product.getPrice()));
        product.setPrice(new BigDecimal("199.99"));
        assertEquals(0, new BigDecimal("199.99").compareTo(product.getPrice()));
    }

    @Test
    public void testGetAndSetStock() {
        assertEquals(Integer.valueOf(100), product.getStock());
        product.setStock(0);
        assertEquals(Integer.valueOf(0), product.getStock());
    }

    @Test
    public void testGetAndSetImagePath() {
        assertEquals("/images/test.png", product.getImagePath());
        product.setImagePath("/new/path.jpg");
        assertEquals("/new/path.jpg", product.getImagePath());
    }

    @Test
    public void testGetAndSetCategoryName() {
        assertEquals("电子产品", product.getCategoryName());
        product.setCategoryName("日用品");
        assertEquals("日用品", product.getCategoryName());
    }

    @Test
    public void testDefaultValues() {
        Product p = new Product();
        assertNull(p.getProductId());
        assertNull(p.getCategoryId());
        assertNull(p.getProductName());
        assertNull(p.getPrice());
        assertNull(p.getStock());
        assertNull(p.getImagePath());
        assertNull(p.getCategoryName());
    }

    @Test
    public void testSerializable() throws Exception {
        // Product 实现了 Serializable 接口，验证序列化和反序列化后数据一致
        ByteArrayOutputStream bos = new ByteArrayOutputStream();
        ObjectOutputStream oos = new ObjectOutputStream(bos);
        oos.writeObject(product);
        oos.flush();

        ByteArrayInputStream bis = new ByteArrayInputStream(bos.toByteArray());
        ObjectInputStream ois = new ObjectInputStream(bis);
        Product deserialized = (Product) ois.readObject();

        assertEquals(product.getProductId(), deserialized.getProductId());
        assertEquals(product.getProductName(), deserialized.getProductName());
        assertEquals(0, product.getPrice().compareTo(deserialized.getPrice()));
        assertEquals(product.getStock(), deserialized.getStock());
    }

    @Test
    public void testPriceWithZero() {
        product.setPrice(BigDecimal.ZERO);
        assertEquals(0, BigDecimal.ZERO.compareTo(product.getPrice()));
    }

    @Test
    public void testPriceWithLargeValue() {
        BigDecimal largePrice = new BigDecimal("999999.99");
        product.setPrice(largePrice);
        assertEquals(0, largePrice.compareTo(product.getPrice()));
    }

    @Test
    public void testStockBoundaryZero() {
        product.setStock(0);
        assertEquals(Integer.valueOf(0), product.getStock());
    }

    @Test
    public void testProductNameWithSpecialChars() {
        product.setProductName("商品@#$%^&*()");
        assertEquals("商品@#$%^&*()", product.getProductName());
    }

    @Test
    public void testProductNameWithChineseAndEnglish() {
        product.setProductName("Apple 苹果 iPhone 15");
        assertEquals("Apple 苹果 iPhone 15", product.getProductName());
    }
}
