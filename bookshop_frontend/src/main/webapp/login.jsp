<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html>
<head>
    <title>Bookshop Login</title>
    <script>
        function login(event) {
            event.preventDefault();
            var username = document.getElementById("username").value.trim();
            var password = document.getElementById("password").value.trim();
            if (!username || !password) {
                alert("Both fields are required!");
                return;
            }
            fetch("http://localhost:8080/bookshop_backend/api/auth", {
                method: "POST",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify({ username, password })
            })
            .then(res => {
                if (res.ok) return res.json();
                throw new Error("Invalid credentials");
            })
            .then(data => {
                window.location.href = "dashboard.jsp";
            })
            .catch(err => {
                alert("Login failed: " + err.message);
            });
        }
    </script>
</head>
<body>
    <h2>Login to Bookshop</h2>
    <form onsubmit="login(event)">
        <label>Username: <input type="text" id="username" name="username" /></label><br/><br/>
        <label>Password: <input type="password" id="password" name="password" /></label><br/><br/>
        <button type="submit">Login</button>
    </form>
</body>
</html>