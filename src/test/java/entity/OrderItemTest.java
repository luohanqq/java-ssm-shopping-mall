package entity;

import org.junit.Before;
import org.junit.Test;

import java.math.BigDecimal;

import static org.junit.Assert.*;

public class OrderItemTest {

    private OrderItem orderItem;

    @Before
    public void setUp() {
        orderItem = new OrderItem();
        orderItem.setItemId(1);
        orderItem.setOrderId("order-abc-123");
        orderItem.setProductId(100);
        orderItem.setProductName("订单项商品");
        orderItem.setQuantity(2);
        orderItem.setPrice(new BigDecimal("88.50"));
    }

    @Test
    public void testGetAndSetItemId() {
        assertEquals(1, orderItem.getItemId());
        orderItem.setItemId(999);
        assertEquals(999, orderItem.getItemId());
    }

    @Test
    public void testGetAndSetOrderId() {
        assertEquals("order-abc-123", orderItem.getOrderId());
        orderItem.setOrderId("new-order-id");
        assertEquals("new-order-id", orderItem.getOrderId());
    }

    @Test
    public void testGetAndSetProductId() {
        assertEquals(100, orderItem.getProductId());
        orderItem.setProductId(200);
        assertEquals(200, orderItem.getProductId());
    }

    @Test
    public void testGetAndSetProductName() {
        assertEquals("订单项商品", orderItem.getProductName());
        orderItem.setProductName("修改后的名称");
        assertEquals("修改后的名称", orderItem.getProductName());
    }

    @Test
    public void testGetAndSetQuantity() {
        assertEquals(2, orderItem.getQuantity());
        orderItem.setQuantity(10);
        assertEquals(10, orderItem.getQuantity());
    }

    @Test
    public void testGetAndSetPrice() {
        assertEquals(0, new BigDecimal("88.50").compareTo(orderItem.getPrice()));
        orderItem.setPrice(new BigDecimal("0.01"));
        assertEquals(0, new BigDecimal("0.01").compareTo(orderItem.getPrice()));
    }

    @Test
    public void testDefaultValues() {
        OrderItem item = new OrderItem();
        assertEquals(0, item.getItemId());
        assertNull(item.getOrderId());
        assertEquals(0, item.getProductId());
        assertNull(item.getProductName());
        assertEquals(0, item.getQuantity());
        assertNull(item.getPrice());
    }

    @Test
    public void testCalculateSubtotal() {
        // 验证小计金额 = 单价 * 数量
        BigDecimal subtotal = orderItem.getPrice().multiply(new BigDecimal(orderItem.getQuantity()));
        assertEquals(0, new BigDecimal("177.00").compareTo(subtotal));
    }

    @Test
    public void testQuantityBoundaryOne() {
        orderItem.setQuantity(1);
        assertEquals(1, orderItem.getQuantity());
        BigDecimal subtotal = orderItem.getPrice().multiply(new BigDecimal(orderItem.getQuantity()));
        assertEquals(0, orderItem.getPrice().compareTo(subtotal));
    }
}
