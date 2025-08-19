package com.mycompany.bookshop_backend.resources;

import jakarta.ws.rs.core.Response;
import java.math.BigDecimal;
import org.junit.jupiter.api.Test;
import org.mockito.MockedStatic;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.*;
import static org.mockito.Mockito.*;

public class ItemResourceTest {

@Test
public void testAddItemSuccess() throws SQLException {
    // Arrange
    ItemResource.Item item = new ItemResource.Item();
    item.setCategory("Fiction");
    item.setName("Book Title");
    item.setPricePerUnit(new BigDecimal("100.00"));
    item.setQuantity(0);

    Connection mockConn = mock(Connection.class);
    PreparedStatement mockStmt = mock(PreparedStatement.class);

    when(mockConn.prepareStatement(anyString())).thenReturn(mockStmt);
    when(mockStmt.executeUpdate()).thenReturn(1);

    try (MockedStatic<DBUtil> dbStatic = mockStatic(DBUtil.class)) {
        dbStatic.when(DBUtil::getConnection).thenReturn(mockConn);

        ItemResource resource = new ItemResource();
        Response response = resource.addItem(item);

        assertEquals(200, response.getStatus());
        assertTrue(response.getEntity().toString().contains("Item added successfully"));

        // Correct order based on SQL
        verify(mockStmt).setString(1, "Fiction");
        verify(mockStmt).setString(2, "Book Title");
        verify(mockStmt).setBigDecimal(3, new BigDecimal("100.00"));
        verify(mockStmt).setInt(4, 0);
        verify(mockStmt).executeUpdate();
    }
}

    @Test
    public void testGetItemsNoSearch() throws SQLException {
        // Arrange
        Connection mockConn = mock(Connection.class);
        PreparedStatement mockStmt = mock(PreparedStatement.class);
        ResultSet mockRs = mock(ResultSet.class);

        when(mockConn.prepareStatement(anyString())).thenReturn(mockStmt);
        when(mockStmt.executeQuery()).thenReturn(mockRs);
        when(mockRs.next()).thenReturn(true, false);
        when(mockRs.getInt("id")).thenReturn(1);
        when(mockRs.getString("name")).thenReturn("Book Title");
        when(mockRs.getString("category")).thenReturn("Fiction");
        when(mockRs.getDouble("price")).thenReturn(29.99);

        try (MockedStatic<DBUtil> dbStatic = mockStatic(DBUtil.class)) {
            dbStatic.when(DBUtil::getConnection).thenReturn(mockConn);

            ItemResource resource = new ItemResource();
            Response response = resource.getItems(null, null);

            assertEquals(200, response.getStatus());
            assertTrue(response.getEntity() instanceof java.util.List);

            java.util.List<?> items = (java.util.List<?>) response.getEntity();
            assertEquals(1, items.size());
        }
    }

    @Test
    public void testUpdateItemSuccess() throws SQLException {
        // Arrange
        ItemResource.Item item = new ItemResource.Item();
        item.setName("Updated Book");
        item.setCategory("Non-Fiction");
item.setPricePerUnit(new java.math.BigDecimal("100.00"));
        Connection mockConn = mock(Connection.class);
        PreparedStatement mockStmt = mock(PreparedStatement.class);

        when(mockConn.prepareStatement(anyString())).thenReturn(mockStmt);
        when(mockStmt.executeUpdate()).thenReturn(1);

        try (MockedStatic<DBUtil> dbStatic = mockStatic(DBUtil.class)) {
            dbStatic.when(DBUtil::getConnection).thenReturn(mockConn);

            ItemResource resource = new ItemResource();
            Response response = resource.updateItem(1, item);

            assertEquals(200, response.getStatus());
            assertTrue(response.getEntity().toString().contains("Item updated successfully"));
        }
    }

    @Test
    public void testDeleteItemSuccess() throws SQLException {
        // Arrange
        Connection mockConn = mock(Connection.class);
        PreparedStatement mockStmt = mock(PreparedStatement.class);

        when(mockConn.prepareStatement(anyString())).thenReturn(mockStmt);
        when(mockStmt.executeUpdate()).thenReturn(1);

        try (MockedStatic<DBUtil> dbStatic = mockStatic(DBUtil.class)) {
            dbStatic.when(DBUtil::getConnection).thenReturn(mockConn);

            ItemResource resource = new ItemResource();
            Response response = resource.deleteItem(1);

            assertEquals(200, response.getStatus());
            assertTrue(response.getEntity().toString().contains("Item deleted successfully"));
        }
    }

    @Test
    public void testDeleteItemNotFound() throws SQLException {
        // Arrange
        Connection mockConn = mock(Connection.class);
        PreparedStatement mockStmt = mock(PreparedStatement.class);

        when(mockConn.prepareStatement(anyString())).thenReturn(mockStmt);
        when(mockStmt.executeUpdate()).thenReturn(0);

        try (MockedStatic<DBUtil> dbStatic = mockStatic(DBUtil.class)) {
            dbStatic.when(DBUtil::getConnection).thenReturn(mockConn);

            ItemResource resource = new ItemResource();
            Response response = resource.deleteItem(999);

            assertEquals(Response.Status.NOT_FOUND.getStatusCode(), response.getStatus());
            assertTrue(response.getEntity().toString().contains("Item not found"));
        }
    }
}