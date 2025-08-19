package com.mycompany.bookshop_backend.resources;

import jakarta.ws.rs.core.Response;
import org.junit.jupiter.api.Test;
import org.mockito.MockedStatic;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.*;
import static org.mockito.Mockito.*;

public class CustomerResourceTest {

    @Test
    public void testAddCustomerSuccess() throws SQLException {
        // Arrange
        CustomerResource.Customer customer = new CustomerResource.Customer();
        customer.setName("Koshidu Ayon");
        customer.setEmail("koshidu.ayon@example.com");
        customer.setContact("123456789");

        Connection mockConn = mock(Connection.class);
        PreparedStatement mockStmt = mock(PreparedStatement.class);

        when(mockConn.prepareStatement(anyString())).thenReturn(mockStmt);
        when(mockStmt.executeUpdate()).thenReturn(1);

        try (MockedStatic<DBUtil> dbStatic = mockStatic(DBUtil.class)) {
            dbStatic.when(DBUtil::getConnection).thenReturn(mockConn);

            CustomerResource resource = new CustomerResource();
            Response response = resource.addCustomer(customer);

            assertEquals(200, response.getStatus());
            assertTrue(response.getEntity().toString().contains("Customer added successfully"));

            // Verify correct SQL and parameters
            verify(mockStmt).setString(1, "Koshidu Ayon");
            verify(mockStmt).setString(2, "koshidu.ayon@example.com");
            verify(mockStmt).setString(3, "123456789");
            verify(mockStmt).executeUpdate();
        }
    }

    @Test
    public void testGetCustomersNoSearch() throws SQLException {
        // Arrange
        Connection mockConn = mock(Connection.class);
        PreparedStatement mockStmt = mock(PreparedStatement.class);
        ResultSet mockRs = mock(ResultSet.class);

        when(mockConn.prepareStatement(anyString())).thenReturn(mockStmt);
        when(mockStmt.executeQuery()).thenReturn(mockRs);
        when(mockRs.next()).thenReturn(true, false);
        when(mockRs.getInt("id")).thenReturn(1);
        when(mockRs.getString("name")).thenReturn("Ayon Pietersz");
        when(mockRs.getString("email")).thenReturn("ayon.pietersz@example.com");
        when(mockRs.getString("contact")).thenReturn("987654321");

        try (MockedStatic<DBUtil> dbStatic = mockStatic(DBUtil.class)) {
            dbStatic.when(DBUtil::getConnection).thenReturn(mockConn);

            CustomerResource resource = new CustomerResource();
            Response response = resource.getCustomers(null);

            assertEquals(200, response.getStatus());
            assertTrue(response.getEntity() instanceof java.util.List);

            java.util.List<?> customers = (java.util.List<?>) response.getEntity();
            assertEquals(1, customers.size());
        }
    }

    @Test
    public void testUpdateCustomerSuccess() throws SQLException {
        // Arrange
        CustomerResource.Customer customer = new CustomerResource.Customer();
        customer.setName("Ayon Pietersz");
        customer.setEmail("ayon.pietersz@example.com");
        customer.setContact("987654321");

        Connection mockConn = mock(Connection.class);
        PreparedStatement mockStmt = mock(PreparedStatement.class);

        when(mockConn.prepareStatement(anyString())).thenReturn(mockStmt);
        when(mockStmt.executeUpdate()).thenReturn(1);

        try (MockedStatic<DBUtil> dbStatic = mockStatic(DBUtil.class)) {
            dbStatic.when(DBUtil::getConnection).thenReturn(mockConn);

            CustomerResource resource = new CustomerResource();
            Response response = resource.updateCustomer(1, customer);

            assertEquals(200, response.getStatus());
            assertTrue(response.getEntity().toString().contains("Customer updated successfully"));
        }
    }

    @Test
    public void testDeleteCustomerSuccess() throws SQLException {
        // Arrange
        Connection mockConn = mock(Connection.class);
        PreparedStatement mockStmt = mock(PreparedStatement.class);

        when(mockConn.prepareStatement(anyString())).thenReturn(mockStmt);
        when(mockStmt.executeUpdate()).thenReturn(1);

        try (MockedStatic<DBUtil> dbStatic = mockStatic(DBUtil.class)) {
            dbStatic.when(DBUtil::getConnection).thenReturn(mockConn);

            CustomerResource resource = new CustomerResource();
            Response response = resource.deleteCustomer(1);

            assertEquals(200, response.getStatus());
            assertTrue(response.getEntity().toString().contains("Customer deleted successfully"));
        }
    }

    @Test
    public void testDeleteCustomerNotFound() throws SQLException {
        // Arrange
        Connection mockConn = mock(Connection.class);
        PreparedStatement mockStmt = mock(PreparedStatement.class);

        when(mockConn.prepareStatement(anyString())).thenReturn(mockStmt);
        when(mockStmt.executeUpdate()).thenReturn(0);

        try (MockedStatic<DBUtil> dbStatic = mockStatic(DBUtil.class)) {
            dbStatic.when(DBUtil::getConnection).thenReturn(mockConn);

            CustomerResource resource = new CustomerResource();
            Response response = resource.deleteCustomer(999);

            assertEquals(Response.Status.NOT_FOUND.getStatusCode(), response.getStatus());
            assertTrue(response.getEntity().toString().contains("Customer not found"));
        }
    }
}