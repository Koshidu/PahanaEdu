package com.mycompany.bookshop_backend.resources;

import jakarta.ws.rs.*;
import jakarta.ws.rs.core.*;
import java.sql.*;
import java.util.*;

@Path("orders")
@Produces(MediaType.APPLICATION_JSON)
@Consumes(MediaType.APPLICATION_JSON)
public class OrderResource {

    // Lookup customer by contact number
    @GET
    @Path("customer-by-contact")
    public Response getCustomerByContact(@QueryParam("contact") String contact) {
        try (Connection conn = DBUtil.getConnection()) {
            String sql = "SELECT * FROM customers WHERE contact = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, contact);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                Map<String, String> customer = new HashMap<>();
                customer.put("id", String.valueOf(rs.getInt("id")));
                customer.put("name", rs.getString("name"));
                customer.put("email", rs.getString("email"));
                customer.put("contact", rs.getString("contact"));
                return Response.ok(customer).build();
            }
            return Response.status(Response.Status.NOT_FOUND).entity("{}").build();
        } catch (SQLException ex) {
            ex.printStackTrace();
            return Response.serverError().entity("{}").build();
        }
    }

    // Place an order (with optional new customer registration)
    @POST
    public Response placeOrder(OrderRequest req) {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        int customerId = -1;
        try {
            conn = DBUtil.getConnection();
            conn.setAutoCommit(false);

            // Register new customer if needed
            if (req.isNewCustomer()) {
                String sql = "INSERT INTO customers (name, email, contact) VALUES (?, ?, ?)";
                stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
                stmt.setString(1, req.getCustomerName());
                stmt.setString(2, req.getCustomerEmail());
                stmt.setString(3, req.getCustomerContact());
                stmt.executeUpdate();
                rs = stmt.getGeneratedKeys();
                if (rs.next()) customerId = rs.getInt(1);
            } else {
                customerId = req.getCustomerId();
            }

            // Insert order
            String orderSql = "INSERT INTO orders (customer_id, total) VALUES (?, ?)";
            stmt = conn.prepareStatement(orderSql, Statement.RETURN_GENERATED_KEYS);
            stmt.setInt(1, customerId);
            stmt.setBigDecimal(2, req.getTotal());
            stmt.executeUpdate();
            rs = stmt.getGeneratedKeys();
            int orderId = -1;
            if (rs.next()) orderId = rs.getInt(1);

            // Insert order items and update stock
            String itemSql = "INSERT INTO order_items (order_id, item_id, quantity, price_per_unit) VALUES (?, ?, ?, ?)";
            String updateStockSql = "UPDATE items SET quantity = quantity - ? WHERE id = ?";
            for (OrderRequest.OrderItem oi : req.getItems()) {
                // Add order item
                stmt = conn.prepareStatement(itemSql);
                stmt.setInt(1, orderId);
                stmt.setInt(2, oi.getId());
                stmt.setInt(3, oi.getQuantity());
                stmt.setBigDecimal(4, oi.getPricePerUnit());
                stmt.executeUpdate();
                // Update stock
                stmt = conn.prepareStatement(updateStockSql);
                stmt.setInt(1, oi.getQuantity());
                stmt.setInt(2, oi.getId());
                stmt.executeUpdate();
            }
            conn.commit();
            // Return bill/summary
            Map<String, Object> bill = new HashMap<>();
            bill.put("orderId", orderId);
            bill.put("customerId", customerId);
            bill.put("customerName", req.isNewCustomer() ? req.getCustomerName() : req.getCustomerName());
            bill.put("items", req.getItems());
            bill.put("total", req.getTotal());
            return Response.ok(bill).build();
        } catch (Exception e) {
            try { if (conn != null) conn.rollback(); } catch (Exception ignored) {}
            e.printStackTrace();
            return Response.serverError().entity("{\"message\":\"Error completing order\"}").build();
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception ignored) {}
            try { if (stmt != null) stmt.close(); } catch (Exception ignored) {}
            try { if (conn != null) conn.close(); } catch (Exception ignored) {}
        }
    }
    
    
    @GET
@Path("history/{customerId}")
public Response getCustomerOrderHistory(@PathParam("customerId") int customerId) {
    List<Map<String, Object>> orders = new ArrayList<>();
    try (Connection conn = DBUtil.getConnection()) {
        String sql = "SELECT o.id, o.order_time, o.total, " +
                     "GROUP_CONCAT(CONCAT(oi.quantity, ' x ', it.name, ' (@', oi.price_per_unit, ')') SEPARATOR '; ') AS items " +
                     "FROM orders o " +
                     "LEFT JOIN order_items oi ON o.id = oi.order_id " +
                     "LEFT JOIN items it ON oi.item_id = it.id " +
                     "WHERE o.customer_id = ? " +
                     "GROUP BY o.id ORDER BY o.order_time DESC";
        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setInt(1, customerId);
        ResultSet rs = stmt.executeQuery();
        while (rs.next()) {
            Map<String, Object> order = new HashMap<>();
            order.put("id", rs.getInt("id"));
            order.put("orderTime", rs.getString("order_time"));
            order.put("total", rs.getBigDecimal("total"));
            order.put("items", rs.getString("items"));
            orders.add(order);
        }
        return Response.ok(orders).build();
    } catch (SQLException e) {
        e.printStackTrace();
        return Response.serverError().entity("{\"message\": \"Error retrieving order history\"}").build();
    }
}


    // DTO classes for order post
    public static class OrderRequest {
        private int customerId;
        private String customerName;
        private String customerEmail;
        private String customerContact;
        private boolean newCustomer;
        private java.math.BigDecimal total;
        private List<OrderItem> items;

        public int getCustomerId() { return customerId; }
        public void setCustomerId(int customerId) { this.customerId = customerId; }
        public String getCustomerName() { return customerName; }
        public void setCustomerName(String customerName) { this.customerName = customerName; }
        public String getCustomerEmail() { return customerEmail; }
        public void setCustomerEmail(String customerEmail) { this.customerEmail = customerEmail; }
        public String getCustomerContact() { return customerContact; }
        public void setCustomerContact(String customerContact) { this.customerContact = customerContact; }
        public boolean isNewCustomer() { return newCustomer; }
        public void setNewCustomer(boolean newCustomer) { this.newCustomer = newCustomer; }
        public java.math.BigDecimal getTotal() { return total; }
        public void setTotal(java.math.BigDecimal total) { this.total = total; }
        public List<OrderItem> getItems() { return items; }
        public void setItems(List<OrderItem> items) { this.items = items; }

        public static class OrderItem {
            private int id;
            private String name;
            private String category;
            private java.math.BigDecimal pricePerUnit;
            private int quantity;
            public int getId() { return id; }
            public void setId(int id) { this.id = id; }
            public String getName() { return name; }
            public void setName(String name) { this.name = name; }
            public String getCategory() { return category; }
            public void setCategory(String category) { this.category = category; }
            public java.math.BigDecimal getPricePerUnit() { return pricePerUnit; }
            public void setPricePerUnit(java.math.BigDecimal pricePerUnit) { this.pricePerUnit = pricePerUnit; }
            public int getQuantity() { return quantity; }
            public void setQuantity(int quantity) { this.quantity = quantity; }
        }
    }
}