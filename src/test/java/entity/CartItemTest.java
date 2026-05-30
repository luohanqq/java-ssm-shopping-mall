package entity;

import org.junit.Before;
import org.junit.Test;

import java.math.BigDecimal;

import static org.junit.Assert.*;

public class CartItemTest {

    private CartItem cartItem;

    @Before
    public void setUp() {
        cartItem = new CartItem();
        cartItem.setCartId(1);
        cartItem.setUserId(1001);
        cartItem.setProductId(100);
        cartItem.setProductName("购物车商品");
        cartItem.setPrice(new BigDecimal("59.90"));
        cartItem.setQuantity(3);
        cartItem.setChecked(true);
        cartItem.setImagePath("/images/cart.png");
    }

    @Test
    public void testGetAndSetCartId() {
        assertEquals(1, cartItem.getCartId());
        cartItem.setCartId(999);
        assertEquals(999, cartItem.getCartId());
    }

    @Test
    public void testGetAndSetUserId() {
        assertEquals(1001, cartItem.getUserId());
        cartItem.setUserId(2002);
        assertEquals(2002, cartItem.getUserId());
    }

    @Test
    public void testGetAndSetProductId() {
        assertEquals(100, cartItem.getProductId());
        cartItem.setProductId(200);
        assertEquals(200, cartItem.getProductId());
    }

    @Test
    public void testGetAndSetProductName() {
        assertEquals("购物车商品", cartItem.getProductName());
        cartItem.setProductName("新名称");
        assertEquals("新名称", cartItem.getProductName());
    }

    @Test
    public void testGetAndSetPrice() {
        assertEquals(0, new BigDecimal("59.90").compareTo(cartItem.getPrice()));
        cartItem.setPrice(new BigDecimal("0.01"));
        assertEquals(0, new BigDecimal("0.01").compareTo(cartItem.getPrice()));
    }

    @Test
    public void testGetAndSetQuantity() {
        assertEquals(3, cartItem.getQuantity());
        cartItem.setQuantity(10);
        assertEquals(10, cartItem.getQuantity());
    }

    @Test
    public void testGetAndSetChecked() {
        assertTrue(cartItem.isChecked());
        cartItem.setChecked(false);
        assertFalse(cartItem.isChecked());
    }

    @Test
    public void testGetAndSetImagePath() {
        assertEquals("/images/cart.png", cartItem.getImagePath());
        cartItem.setImagePath(null);
        assertNull(cartItem.getImagePath());
    }

    @Test
    public void testDefaultValues() {
        CartItem item = new CartItem();
        assertEquals(0, item.getCartId());
        assertEquals(0, item.getUserId());
        assertEquals(0, item.getProductId());
        assertNull(item.getProductName());
        assertNull(item.getPrice());
        assertEquals(0, item.getQuantity());
        assertFalse(item.isChecked());
        assertNull(item.getImagePath());
    }

    @Test
    public void testQuantityMinimumOne() {
        // 购物车数量最小为1，这是业务逻辑层面的约束
        cartItem.setQuantity(1);
        assertEquals(1, cartItem.getQuantity());
    }

    @Test
    public void testQuantityLargeValue() {
        cartItem.setQuantity(9999);
        assertEquals(9999, cartItem.getQuantity());
    }
}
