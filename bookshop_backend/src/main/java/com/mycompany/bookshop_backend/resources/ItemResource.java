package com.mycompany.bookshop_backend.resources;

import jakarta.ws.rs.*;
import jakarta.ws.rs.core.*;
import java.sql.*;
import java.util.*;

@Path("items")
@Produces(MediaType.APPLICATION_JSON)
@Consumes(MediaType.APPLICATION_JSON)
public class ItemResource {

    @POST
    public Response addItem(Item item) {
        try (Connection conn = DBUtil.getConnection()) {
            String sql = "INSERT INTO items (category, name, price_per_unit, quantity) VALUES (?, ?, ?, ?)";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, item.getCategory());
            stmt.setString(2, item.getName());
            stmt.setBigDecimal(3, item.getPricePerUnit());
            stmt.setInt(4, item.getQuantity());
            stmt.executeUpdate();
            return Response.ok("{\"message\": \"Item added successfully\"}").build();
        } catch (SQLException e) {
            e.printStackTrace();
            return Response.serverError().entity("{\"message\": \"Error adding item\"}").build();
        }
    }

    @GET
    public Response getItems(@QueryParam("search") String search, @QueryParam("category") String category) {
        List<Item> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM items WHERE 1=1");
        if (search != null && !search.trim().isEmpty()) {
            sql.append(" AND name LIKE ?");
        }
        if (category != null && !category.trim().isEmpty() && !"all".equalsIgnoreCase(category)) {
            sql.append(" AND category = ?");
        }
        try (Connection conn = DBUtil.getConnection()) {
            PreparedStatement stmt = conn.prepareStatement(sql.toString());
            int paramIndex = 1;
            if (search != null && !search.trim().isEmpty()) {
                stmt.setString(paramIndex++, "%" + search.trim() + "%");
            }
            if (category != null && !category.trim().isEmpty() && !"all".equalsIgnoreCase(category)) {
                stmt.setString(paramIndex++, category);
            }
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Item i = new Item();
                i.setId(rs.getInt("id"));
                i.setCategory(rs.getString("category"));
                i.setName(rs.getString("name"));
                i.setPricePerUnit(rs.getBigDecimal("price_per_unit"));
                i.setQuantity(rs.getInt("quantity"));
                list.add(i);
            }
            return Response.ok(list).build();
        } catch (SQLException e) {
            e.printStackTrace();
            return Response.serverError().entity("{\"message\": \"Error retrieving items\"}").build();
        }
    }

    @PUT
    @Path("{id}")
    public Response updateItem(@PathParam("id") int id, Item item) {
        try (Connection conn = DBUtil.getConnection()) {
            String sql = "UPDATE items SET category=?, name=?, price_per_unit=?, quantity=? WHERE id=?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, item.getCategory());
            stmt.setString(2, item.getName());
            stmt.setBigDecimal(3, item.getPricePerUnit());
            stmt.setInt(4, item.getQuantity());
            stmt.setInt(5, id);
            int rows = stmt.executeUpdate();
            if (rows > 0) {
                return Response.ok("{\"message\": \"Item updated successfully\"}").build();
            } else {
                return Response.status(Response.Status.NOT_FOUND).entity("{\"message\": \"Item not found\"}").build();
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return Response.serverError().entity("{\"message\": \"Error updating item\"}").build();
        }
    }

    @DELETE
    @Path("{id}")
    public Response deleteItem(@PathParam("id") int id) {
        try (Connection conn = DBUtil.getConnection()) {
            String sql = "DELETE FROM items WHERE id=?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, id);
            int rows = stmt.executeUpdate();
            if (rows > 0) {
                return Response.ok("{\"message\": \"Item deleted successfully\"}").build();
            } else {
                return Response.status(Response.Status.NOT_FOUND).entity("{\"message\": \"Item not found\"}").build();
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return Response.serverError().entity("{\"message\": \"Error deleting item\"}").build();
        }
    }

    // DTO class
    public static class Item {
        private int id;
        private String category;
        private String name;
        private java.math.BigDecimal pricePerUnit;
        private int quantity;

        public int getId() { return id; }
        public void setId(int id) { this.id = id; }

        public String getCategory() { return category; }
        public void setCategory(String category) { this.category = category; }

        public String getName() { return name; }
        public void setName(String name) { this.name = name; }

        public java.math.BigDecimal getPricePerUnit() { return pricePerUnit; }
        public void setPricePerUnit(java.math.BigDecimal pricePerUnit) { this.pricePerUnit = pricePerUnit; }

        public int getQuantity() { return quantity; }
        public void setQuantity(int quantity) { this.quantity = quantity; }
    }
}