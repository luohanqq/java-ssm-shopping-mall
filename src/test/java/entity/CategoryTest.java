package entity;

import org.junit.Before;
import org.junit.Test;

import static org.junit.Assert.*;

public class CategoryTest {

    private Category category;

    @Before
    public void setUp() {
        category = new Category();
        category.setCategoryId(1);
        category.setCategoryName("电子产品");
        category.setIconPath("/icons/electronics.png");
    }

    @Test
    public void testGetAndSetCategoryId() {
        assertEquals(1, category.getCategoryId());
        category.setCategoryId(10);
        assertEquals(10, category.getCategoryId());
    }

    @Test
    public void testGetAndSetCategoryName() {
        assertEquals("电子产品", category.getCategoryName());
        category.setCategoryName("图书音像");
        assertEquals("图书音像", category.getCategoryName());
    }

    @Test
    public void testGetAndSetIconPath() {
        assertEquals("/icons/electronics.png", category.getIconPath());
        category.setIconPath("/icons/book.png");
        assertEquals("/icons/book.png", category.getIconPath());
    }

    @Test
    public void testDefaultValues() {
        Category c = new Category();
        assertEquals(0, c.getCategoryId());
        assertNull(c.getCategoryName());
        assertNull(c.getIconPath());
    }

    @Test
    public void testIconPathNull() {
        category.setIconPath(null);
        assertNull(category.getIconPath());
    }

    @Test
    public void testCategoryNameWithChinese() {
        category.setCategoryName("家用电器");
        assertEquals("家用电器", category.getCategoryName());
    }

    @Test
    public void testCategoryIdZero() {
        category.setCategoryId(0);
        assertEquals(0, category.getCategoryId());
    }

    @Test
    public void testCategoryIdNegative() {
        // 边界测试：负数ID
        category.setCategoryId(-1);
        assertEquals(-1, category.getCategoryId());
    }
}
