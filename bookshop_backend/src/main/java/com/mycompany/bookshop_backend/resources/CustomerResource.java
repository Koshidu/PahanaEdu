package com.mycompany.bookshop_backend.resources;

import jakarta.ws.rs.*;
import jakarta.ws.rs.core.*;
import java.sql.*;
import java.util.*;

@Path("customers")
@Produces(MediaType.APPLICATION_JSON)
@Consumes(MediaType.APPLICATION_JSON)
public class CustomerResource {

    @POST
    public Response addCustomer(Customer customer) {
        try (Connection conn = DBUtil.getConnection()) {
            String sql = "INSERT INTO customers (name, email, contact) VALUES (?, ?, ?)";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, customer.getName());
            stmt.setString(2, customer.getEmail());
            stmt.setString(3, customer.getContact());
            stmt.executeUpdate();
            return Response.ok("{\"message\": \"Customer added successfully\"}").build();
        } catch (SQLException e) {
            e.printStackTrace();
            return Response.serverError().entity("{\"message\": \"Error adding customer\"}").build();
        }
    }

    @GET
    public Response getCustomers(@QueryParam("search") String search) {
        List<Customer> list = new ArrayList<>();
        String sql = "SELECT * FROM customers";
        if (search != null && !search.trim().isEmpty()) {
            sql += " WHERE name LIKE ? OR contact LIKE ?";
        }
        try (Connection conn = DBUtil.getConnection()) {
            PreparedStatement stmt = conn.prepareStatement(sql);
            if (search != null && !search.trim().isEmpty()) {
                String pattern = "%" + search.trim() + "%";
                stmt.setString(1, pattern);
                stmt.setString(2, pattern);
            }
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Customer c = new Customer();
                c.setId(rs.getInt("id"));
                c.setName(rs.getString("name"));
                c.setEmail(rs.getString("email"));
                c.setContact(rs.getString("contact"));
                list.add(c);
            }
            return Response.ok(list).build();
        } catch (SQLException e) {
            e.printStackTrace();
            return Response.serverError().entity("{\"message\": \"Error retrieving customers\"}").build();
        }
    }

    @PUT
    @Path("{id}")
    public Response updateCustomer(@PathParam("id") int id, Customer customer) {
        try (Connection conn = DBUtil.getConnection()) {
            String sql = "UPDATE customers SET name=?, email=?, contact=? WHERE id=?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, customer.getName());
            stmt.setString(2, customer.getEmail());
            stmt.setString(3, customer.getContact());
            stmt.setInt(4, id);
            int rows = stmt.executeUpdate();
            if (rows > 0) {
                return Response.ok("{\"message\": \"Customer updated successfully\"}").build();
            } else {
                return Response.status(Response.Status.NOT_FOUND).entity("{\"message\": \"Customer not found\"}").build();
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return Response.serverError().entity("{\"message\": \"Error updating customer\"}").build();
        }
    }

    @DELETE
    @Path("{id}")
    public Response deleteCustomer(@PathParam("id") int id) {
        try (Connection conn = DBUtil.getConnection()) {
            String sql = "DELETE FROM customers WHERE id=?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, id);
            int rows = stmt.executeUpdate();
            if (rows > 0) {
                return Response.ok("{\"message\": \"Customer deleted successfully\"}").build();
            } else {
                return Response.status(Response.Status.NOT_FOUND).entity("{\"message\": \"Customer not found\"}").build();
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return Response.serverError().entity("{\"message\": \"Error deleting customer\"}").build();
        }
    }

   

    // DTO class
    public static class Customer {
        private int id;
        private String name;
        private String email;
        private String contact;

        public int getId() { return id; }
        public void setId(int id) { this.id = id; }
        public String getName() { return name; }
        public void setName(String name) { this.name = name; }
        public String getEmail() { return email; }
        public void setEmail(String email) { this.email = email; }
        public String getContact() { return contact; }
        public void setContact(String contact) { this.contact = contact; }
    }
}