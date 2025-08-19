package com.mycompany.bookshop_backend.resources;

import jakarta.ws.rs.core.Response;
import org.junit.jupiter.api.Test;
import org.mockito.MockedStatic;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.*;
import static org.mockito.Mockito.*;

public class OrderResourceTest {

    @Test
    public void testGetCustomerByContactSuccess() throws SQLException {
        // Arrange
        String contact = "0714651404";
        Connection mockConn = mock(Connection.class);
        PreparedStatement mockStmt = mock(PreparedStatement.class);
        ResultSet mockRs = mock(ResultSet.class);

        when(mockConn.prepareStatement(anyString())).thenReturn(mockStmt);
        when(mockStmt.executeQuery()).thenReturn(mockRs);
        when(mockRs.next()).thenReturn(true);
        when(mockRs.getInt("id")).thenReturn(1);
        when(mockRs.getString("name")).thenReturn("Ayon Pietersz");
        when(mockRs.getString("email")).thenReturn("ayon.pietersz@example.com");
        when(mockRs.getString("contact")).thenReturn(contact);

        try (MockedStatic<DBUtil> dbStatic = mockStatic(DBUtil.class)) {
            dbStatic.when(DBUtil::getConnection).thenReturn(mockConn);

            OrderResource resource = new OrderResource();
            Response response = resource.getCustomerByContact(contact);

            assertEquals(200, response.getStatus());
            assertTrue(response.getEntity().toString().contains("Ayon Pietersz"));
        }
    }

    @Test
    public void testPlaceOrderSuccess() throws SQLException {
        // Arrange
        OrderResource.OrderRequest req = new OrderResource.OrderRequest();
        req.setCustomerId(1);
        req.setCustomerName("Ayon Pietersz");
        req.setCustomerEmail("ayon.pietersz@example.com");
        req.setCustomerContact("0714651404");
        req.setNewCustomer(false);
        req.setTotal(new BigDecimal("351.00"));

        List<OrderResource.OrderRequest.OrderItem> items = new ArrayList<>();

        OrderResource.OrderRequest.OrderItem item1 = new OrderResource.OrderRequest.OrderItem();
        item1.setId(10);
        item1.setName("Item Name 1");
        item1.setCategory("Category 1");
        item1.setPricePerUnit(new BigDecimal("100.00"));
        item1.setQuantity(1);

        OrderResource.OrderRequest.OrderItem item2 = new OrderResource.OrderRequest.OrderItem();
        item2.setId(11);
        item2.setName("Item Name 2");
        item2.setCategory("Category 2");
        item2.setPricePerUnit(new BigDecimal("125.50"));
        item2.setQuantity(2);

        items.add(item1);
        items.add(item2);

        req.setItems(items);

        Connection mockConn = mock(Connection.class);
        PreparedStatement mockStmt = mock(PreparedStatement.class);
        ResultSet mockOrderKeys = mock(ResultSet.class);

        // Mock for order insertion and generated key
        when(mockConn.prepareStatement(anyString(), eq(PreparedStatement.RETURN_GENERATED_KEYS))).thenReturn(mockStmt);
        when(mockConn.prepareStatement(anyString())).thenReturn(mockStmt);
        when(mockStmt.executeUpdate()).thenReturn(1);
        when(mockStmt.getGeneratedKeys()).thenReturn(mockOrderKeys);
        when(mockOrderKeys.next()).thenReturn(true);
        when(mockOrderKeys.getInt(1)).thenReturn(5001);

        try (MockedStatic<DBUtil> dbStatic = mockStatic(DBUtil.class)) {
            dbStatic.when(DBUtil::getConnection).thenReturn(mockConn);

            OrderResource resource = new OrderResource();
            Response response = resource.placeOrder(req);

            assertEquals(200, response.getStatus());

            // The returned entity is a bill with orderId, customerId, etc.
            assertTrue(response.getEntity().toString().contains("orderId"));
            assertTrue(response.getEntity().toString().contains("customerId"));
        }
    }

    @Test
    public void testGetCustomerOrderHistorySuccess() throws SQLException {
        // Arrange
        int customerId = 1;
        Connection mockConn = mock(Connection.class);
        PreparedStatement mockStmt = mock(PreparedStatement.class);
        ResultSet mockRs = mock(ResultSet.class);

        when(mockConn.prepareStatement(anyString())).thenReturn(mockStmt);
        when(mockStmt.executeQuery()).thenReturn(mockRs);
        when(mockRs.next()).thenReturn(true, false);
        when(mockRs.getInt("id")).thenReturn(1001);
        when(mockRs.getString("order_time")).thenReturn("2025-08-17 14:22:00");
        when(mockRs.getBigDecimal("total")).thenReturn(new BigDecimal("351.00"));
        when(mockRs.getString("items")).thenReturn("1 x Item Name 1 (@100.00); 2 x Item Name 2 (@125.50)");

        try (MockedStatic<DBUtil> dbStatic = mockStatic(DBUtil.class)) {
            dbStatic.when(DBUtil::getConnection).thenReturn(mockConn);

            OrderResource resource = new OrderResource();
            Response response = resource.getCustomerOrderHistory(customerId);

            assertEquals(200, response.getStatus());
            assertTrue(response.getEntity() instanceof List);

            List<?> orders = (List<?>) response.getEntity();
            assertEquals(1, orders.size());
        }
    }
}