package com.mycompany.bookshop_backend.resources;

import jakarta.ws.rs.core.Response;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

public class AuthResourceTest {

    @Test
    public void testLoginSuccess() {
        // Arrange
        AuthResource.LoginRequest loginRequest = new AuthResource.LoginRequest();
        loginRequest.setUsername("admin");
        loginRequest.setPassword("admin123");
        AuthResource instance = new AuthResource();

        // Act
        Response result = instance.login(loginRequest);

        // Assert: Should succeed (usually HTTP 200)
        assertEquals(200, result.getStatus());
        assertTrue(result.getEntity().toString().toLowerCase().contains("success"));
    }

    @Test
    public void testLoginFailure() {
        // Arrange
        AuthResource.LoginRequest loginRequest = new AuthResource.LoginRequest();
        loginRequest.setUsername("admin");
        loginRequest.setPassword("wrongpassword");
        AuthResource instance = new AuthResource();

        // Act
        Response result = instance.login(loginRequest);

        // Assert: Should fail (usually HTTP 401 Unauthorized)
        assertEquals(401, result.getStatus());
        assertTrue(result.getEntity().toString().toLowerCase().contains("invalid"));
    }
}