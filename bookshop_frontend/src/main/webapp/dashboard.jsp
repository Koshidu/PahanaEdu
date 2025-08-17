<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html>
<head>
    <title>Bookshop Dashboard</title>
    <style>
        .card-container {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            margin-top: 40px;
        }
        .card {
            width: 200px;
            height: 120px;
            background: #f2f2f2;
            border-radius: 8px;
            box-shadow: 0 2px 5px #bbb;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
            cursor: pointer;
            transition: box-shadow 0.2s;
        }
        .card:hover { box-shadow: 0 6px 15px #888; }
    </style>
</head>
<body>
    <h2>Bookshop Dashboard</h2>
    <div class="card-container">
        <div class="card" onclick="location.href='start_selling.jsp'">Start Selling</div>
        <div class="card" onclick="location.href='add_customer.jsp'">Add Customers</div>
        <div class="card" onclick="location.href='view_customers.jsp'">View Customers</div>
        <div class="card" onclick="location.href='add_item.jsp'">Add Items</div>
        <div class="card" onclick="location.href='view_items.jsp'">View Items</div>
        <div class="card" onclick="location.href='help.jsp'">Help</div>
    </div>
</body>
</html>