<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html>
<head>
    <title>Add Customer | Bookshop</title>
    <script>
        function addCustomer(event) {
            event.preventDefault();
            // Gather values
            var name = document.getElementById("name").value.trim();
            var email = document.getElementById("email").value.trim();
            var contact = document.getElementById("contact").value.trim();

            // Frontend validation
            if (!name || !email || !contact) {
                alert("All fields are required!");
                return;
            }
            // Simple email validation
            if (!/\S+@\S+\.\S+/.test(email)) {
                alert("Email is invalid!");
                return;
            }

            fetch("http://localhost:8080/bookshop_backend/api/customers", {
                method: "POST",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify({ name, email, contact })
            })
            .then(res => res.json())
            .then(data => {
                alert(data.message);
                document.getElementById("customerForm").reset();
            })
            .catch(() => {
                alert("Error adding customer. Please try again.");
            });
        }
    </script>
</head>
<body>
    <h2>Add Customer</h2>
    <form id="customerForm" onsubmit="addCustomer(event)">
        <label>Name: <input type="text" id="name" name="name" /></label><br/><br/>
        <label>Email: <input type="email" id="email" name="email" /></label><br/><br/>
        <label>Contact Number: <input type="text" id="contact" name="contact" /></label><br/><br/>
        <button type="submit">Add Customer</button>
    </form>
    <br>
    <a href="dashboard.jsp">Back to Dashboard</a>
</body>
</html>