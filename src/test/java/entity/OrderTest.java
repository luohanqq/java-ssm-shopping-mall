package entity;

import org.junit.Before;
import org.junit.Test;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import static org.junit.Assert.*;

public class OrderTest {

    private Order order;

    @Before
    public void setUp() {
        order = new Order();
        order.setOrderId("abc123def456");
        order.setUserId(1001);
        order.setTotalAmount(new BigDecimal("299.70"));
        order.setCreateTime(new Date());
        order.setStatus("已下单");
    }

    @Test
    public void testGetAndSetOrderId() {
        assertEquals("abc123def456", order.getOrderId());
        order.setOrderId("newOrderId789");
        assertEquals("newOrderId789", order.getOrderId());
    }

    @Test
    public void testGetAndSetUserId() {
        assertEquals(1001, order.getUserId());
        order.setUserId(2002);
        assertEquals(2002, order.getUserId());
    }

    @Test
    public void testGetAndSetTotalAmount() {
        assertEquals(0, new BigDecimal("299.70").compareTo(order.getTotalAmount()));
        order.setTotalAmount(new BigDecimal("0.01"));
        assertEquals(0, new BigDecimal("0.01").compareTo(order.getTotalAmount()));
    }

    @Test
    public void testGetAndSetCreateTime() {
        assertNotNull(order.getCreateTime());
        Date newDate = new Date(0L);
        order.setCreateTime(newDate);
        assertEquals(newDate, order.getCreateTime());
    }

    @Test
    public void testGetAndSetStatus() {
        assertEquals("已下单", order.getStatus());
        order.setStatus("已完成");
        assertEquals("已完成", order.getStatus());
    }

    @Test
    public void testItemsListInitialized() {
        // 验证 items 列表默认已初始化（非 null）
        assertNotNull(order.getItems());
        assertTrue(order.getItems().isEmpty());
    }

    @Test
    public void testAddOrderItems() {
        OrderItem item1 = new OrderItem();
        item1.setProductId(1);
        item1.setProductName("商品A");
        item1.setQuantity(2);
        item1.setPrice(new BigDecimal("50.00"));

        OrderItem item2 = new OrderItem();
        item2.setProductId(2);
        item2.setProductName("商品B");
        item2.setQuantity(1);
        item2.setPrice(new BigDecimal("199.70"));

        List<OrderItem> items = new ArrayList<>();
        items.add(item1);
        items.add(item2);
        order.setItems(items);

        assertEquals(2, order.getItems().size());
        assertEquals("商品A", order.getItems().get(0).getProductName());
        assertEquals("商品B", order.getItems().get(1).getProductName());
    }

    @Test
    public void testReplaceItemsList() {
        OrderItem item = new OrderItem();
        item.setProductId(10);
        List<OrderItem> newItems = new ArrayList<>();
        newItems.add(item);
        order.setItems(newItems);
        assertEquals(1, order.getItems().size());
        assertEquals(10, order.getItems().get(0).getProductId());
    }

    @Test
    public void testDefaultValues() {
        Order o = new Order();
        assertNull(o.getOrderId());
        assertEquals(0, o.getUserId());
        assertNull(o.getTotalAmount());
        assertNull(o.getCreateTime());
        assertNull(o.getStatus());
        assertNotNull(o.getItems());
    }

    @Test
    public void testStatusTransitions() {
        // 模拟订单状态流转
        order.setStatus("已下单");
        assertEquals("已下单", order.getStatus());

        order.setStatus("已发货");
        assertEquals("已发货", order.getStatus());

        order.setStatus("已完成");
        assertEquals("已完成", order.getStatus());

        order.setStatus("已取消");
        assertEquals("已取消", order.getStatus());
    }
}
