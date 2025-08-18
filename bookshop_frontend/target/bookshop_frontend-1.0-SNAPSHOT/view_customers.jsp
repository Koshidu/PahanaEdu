<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Customers | Bookshop</title>
    <style>
        table { border-collapse: collapse; width: 90%; margin: 20px 0;}
        th, td {border: 1px solid #ccc; padding: 10px;}
        th {background: #eee;}
        tr:hover {background: #f8f8f8;}
        .action-btn {margin: 0 4px; padding: 4px 10px; border-radius: 3px; border: none; cursor: pointer;}
        .edit-btn {background: #4caf50; color: #fff;}
        .delete-btn {background: #f44336; color: #fff;}
        .history-btn {background: #2196F3; color: #fff;}
        .search-box {margin-top: 20px;}
        .modal { display: none; position: fixed; top: 0; left:0; width: 100vw; height: 100vh; background: rgba(0,0,0,0.2); justify-content: center; align-items: center;}
        .modal-content { background: #fff; padding: 24px; border-radius: 6px; min-width: 400px; max-width: 90vw; max-height: 80vh; overflow-y: auto;}
        .modal-header {font-weight: bold; margin-bottom: 10px;}
        .close-btn {float: right; cursor: pointer; font-weight: bold;}
    </style>
    <script>
        let editingId = null;
        function loadCustomers(search = '') {
            fetch(`http://localhost:8080/bookshop_backend/api/customers${search ? "?search="+encodeURIComponent(search) : ""}`)
                .then(res => res.json())
                .then(customers => {
                    let rows = customers.map(c =>
                        `<tr>
                            <td>${c.id}</td>
                            <td>${c.name}</td>
                            <td>${c.email}</td>
                            <td>${c.contact}</td>
                            <td>
                                <button class="action-btn edit-btn" onclick="showEditModal(${c.id}, '${encodeURIComponent(c.name)}', '${encodeURIComponent(c.email)}', '${encodeURIComponent(c.contact)}')">Edit</button>
                                <button class="action-btn delete-btn" onclick="deleteCustomer(${c.id})">Delete</button>
                                <button class="action-btn history-btn" onclick="viewOrderHistory(${c.id}, '${encodeURIComponent(c.name)}')">View Order History</button>
                            </td>
                        </tr>`
                    ).join('');
                    document.getElementById("tableBody").innerHTML = rows;
                })
                .catch(() => {
                    document.getElementById("tableBody").innerHTML = "<tr><td colspan='5'>Failed to load customers.</td></tr>";
                });
        }
        function showEditModal(id, name, email, contact) {
            editingId = id;
            document.getElementById("editName").value = decodeURIComponent(name);
            document.getElementById("editEmail").value = decodeURIComponent(email);
            document.getElementById("editContact").value = decodeURIComponent(contact);
            document.getElementById("editModal").style.display = "flex";
        }
        function closeEditModal() {
            editingId = null;
            document.getElementById("editModal").style.display = "none";
        }
        function updateCustomer(event) {
            event.preventDefault();
            let name = document.getElementById("editName").value.trim();
            let email = document.getElementById("editEmail").value.trim();
            let contact = document.getElementById("editContact").value.trim();
            if (!name || !email || !contact) { alert("All fields required!"); return; }
            fetch(`http://localhost:8080/bookshop_backend/api/customers/${editingId}`, {
                method: "PUT",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify({ name, email, contact })
            })
            .then(res => res.json())
            .then(data => {
                alert(data.message);
                closeEditModal();
                loadCustomers(document.getElementById("search").value);
            })
            .catch(() => alert("Error updating customer."));
        }
        function deleteCustomer(id) {
            if (!confirm("Are you sure you want to delete this customer?")) return;
            fetch(`http://localhost:8080/bookshop_backend/api/customers/${id}`, {
                method: "DELETE"
            })
            .then(res => res.json())
            .then(data => {
                alert(data.message);
                loadCustomers(document.getElementById("search").value);
            })
            .catch(() => alert("Error deleting customer."));
        }
        function searchCustomers() {
            let s = document.getElementById("search").value;
            loadCustomers(s);
        }
        // Order history popup
        function viewOrderHistory(customerId, customerName) {
            document.getElementById("orderHistoryModal").style.display = "flex";
            document.getElementById("orderHistoryTitle").innerText = "Order History for " + decodeURIComponent(customerName);
            let contentDiv = document.getElementById("orderHistoryContent");
            contentDiv.innerHTML = "Loading...";
            fetch(`http://localhost:8080/bookshop_backend/api/orders/history/${customerId}`)
                .then(res => res.json())
                .then(orders => {
                    if (!orders.length) {
                        contentDiv.innerHTML = "<i>No order history found for this customer.</i>";
                        return;
                    }
                    let html = `<table style="width:100%">
                        <tr>
                            <th>Order ID</th>
                            <th>Date/Time</th>
                            <th>Items</th>
                            <th>Total</th>
                        </tr>`;
                    for (let o of orders) {
                        html += `<tr>
                            <td>${o.id}</td>
                            <td>${o.orderTime}</td>
                            <td>${o.items.replaceAll('; ','<br>')}</td>
                            <td>${o.total}</td>
                        </tr>`;
                    }
                    html += "</table>";
                    contentDiv.innerHTML = html;
                })
                .catch(() => {
                    contentDiv.innerHTML = "<i>Error loading order history.</i>";
                });
        }
        function closeOrderHistoryModal() {
            document.getElementById("orderHistoryModal").style.display = "none";
        }
        window.onload = () => loadCustomers();
    </script>
</head>
<body>
    <h2>Customer List</h2>
    <div class="search-box">
        <input type="text" id="search" placeholder="Search by name or phone..." />
        <button onclick="searchCustomers()">Search</button>
        <button onclick="document.getElementById('search').value=''; loadCustomers();">Clear</button>
    </div>
    <table>
        <thead>
            <tr>
                <th>ID</th><th>Name</th><th>Email</th><th>Contact</th><th>Actions</th>
            </tr>
        </thead>
        <tbody id="tableBody"></tbody>
    </table>
    <a href="dashboard.jsp">Back to Dashboard</a>

    <!-- Edit Modal -->
    <div class="modal" id="editModal">
        <div class="modal-content">
            <span class="close-btn" onclick="closeEditModal()">&times;</span>
            <div class="modal-header">Edit Customer</div>
            <form onsubmit="updateCustomer(event)">
                <label>Name: <input type="text" id="editName" required /></label><br/><br/>
                <label>Email: <input type="email" id="editEmail" required /></label><br/><br/>
                <label>Contact: <input type="text" id="editContact" required /></label><br/><br/>
                <button type="submit">Update</button>
                <button type="button" onclick="closeEditModal()">Cancel</button>
            </form>
        </div>
    </div>
    <!-- Order History Modal -->
    <div class="modal" id="orderHistoryModal">
        <div class="modal-content">
            <span class="close-btn" onclick="closeOrderHistoryModal()">&times;</span>
            <div class="modal-header" id="orderHistoryTitle"></div>
            <div id="orderHistoryContent"></div>
        </div>
    </div>
</body>
</html>