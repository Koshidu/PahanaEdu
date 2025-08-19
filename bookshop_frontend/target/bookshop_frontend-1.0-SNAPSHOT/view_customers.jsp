<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Customers | PahanaEdu Bookshop</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            min-height: 100vh;
            background: linear-gradient(135deg, #332D56, #4E6688);
        }

        /* Header Styles - Same as dashboard */
        .main-header {
            background: #332D56;
            padding: 1rem 2rem;
            position: sticky;
            top: 0;
            z-index: 1000;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
        }

        .header-content {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            color: #E3EEB2;
            text-decoration: none;
            font-size: 1.5rem;
            font-weight: bold;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .logo:hover {
            color: #71C0BB;
        }

        .header-right {
            display: flex;
            align-items: center;
            gap: 2rem;
        }

        .user-info {
            color: #E3EEB2;
            text-align: right;
        }

        .nav-links {
            display: flex;
            gap: 1.5rem;
            align-items: center;
        }

        .nav-link {
            color: #E3EEB2;
            text-decoration: none;
            font-size: 0.9rem;
            transition: color 0.3s ease;
        }

        .nav-link:hover {
            color: #71C0BB;
        }

        .logout-btn {
            background: #71C0BB;
            color: white;
            border: none;
            padding: 0.5rem 1rem;
            border-radius: 5px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .logout-btn:hover {
            background: #E3EEB2;
            color: #332D56;
        }

        /* Main Content Styles */
        .main-container {
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 2rem;
        }

        .page-title {
            background: rgba(255, 255, 255, 0.95);
            padding: 1.5rem;
            border-radius: 15px;
            margin-bottom: 2rem;
            display: flex;
            align-items: center;
            gap: 1rem;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }

        .page-title h2 {
            color: #332D56;
            font-size: 1.8rem;
        }

        .page-title i {
            color: #71C0BB;
            font-size: 2rem;
        }

        /* Search Box Styles */
        .search-box {
            background: rgba(255, 255, 255, 0.95);
            padding: 1.5rem;
            border-radius: 15px;
            margin-bottom: 1.5rem;
            display: flex;
            gap: 1rem;
            align-items: center;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }

        .search-input {
            flex: 1;
            padding: 0.8rem;
            border: 2px solid #E3EEB2;
            border-radius: 8px;
            font-size: 1rem;
            transition: all 0.3s ease;
        }

        .search-input:focus {
            outline: none;
            border-color: #71C0BB;
            box-shadow: 0 0 0 3px rgba(113, 192, 187, 0.2);
        }

        .btn {
            padding: 0.8rem 1.5rem;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .search-btn {
            background: #71C0BB;
            color: white;
        }

        .clear-btn {
            background: #4E6688;
            color: white;
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        }

        /* Table Styles */
        .table-container {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 15px;
            padding: 1.5rem;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin: 0;
        }

        th, td {
            padding: 1rem;
            text-align: left;
            border-bottom: 1px solid #E3EEB2;
        }

        th {
            background: #332D56;
            color: #E3EEB2;
            font-weight: 600;
        }

        tr:hover {
            background: rgba(113, 192, 187, 0.1);
        }

        .action-btn {
            padding: 0.5rem 1rem;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s ease;
            margin: 0 0.25rem;
        }

        .edit-btn {
            background: #71C0BB;
            color: white;
        }

        .delete-btn {
            background: #ff4444;
            color: white;
        }

        .history-btn {
            background: #4E6688;
            color: white;
        }

        .action-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        }

        /* Modal Styles */
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(51, 45, 86, 0.8);
            justify-content: center;
            align-items: center;
            z-index: 1000;
        }

        .modal-content {
            background: white;
            padding: 2rem;
            border-radius: 15px;
            width: 90%;
            max-width: 500px;
            position: relative;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.2);
        }

        .modal-header {
            color: #332D56;
            font-size: 1.5rem;
            font-weight: bold;
            margin-bottom: 1.5rem;
            padding-bottom: 0.5rem;
            border-bottom: 2px solid #E3EEB2;
        }

        .close-btn {
            position: absolute;
            top: 1rem;
            right: 1rem;
            font-size: 1.5rem;
            color: #4E6688;
            cursor: pointer;
            transition: color 0.3s ease;
        }

        .close-btn:hover {
            color: #ff4444;
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-group label {
            display: block;
            color: #332D56;
            margin-bottom: 0.5rem;
            font-weight: 500;
        }

        .form-group input {
            width: 100%;
            padding: 0.8rem;
            border: 2px solid #E3EEB2;
            border-radius: 8px;
            font-size: 1rem;
            transition: all 0.3s ease;
        }

        .form-group input:focus {
            outline: none;
            border-color: #71C0BB;
            box-shadow: 0 0 0 3px rgba(113, 192, 187, 0.2);
        }

        .modal-footer {
            display: flex;
            gap: 1rem;
            margin-top: 2rem;
        }

        .modal-footer button {
            flex: 1;
            padding: 0.8rem;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .back-link {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            color: #E3EEB2;
            text-decoration: none;
            margin-top: 1rem;
            padding: 0.5rem 1rem;
            border-radius: 5px;
            transition: all 0.3s ease;
        }

        .back-link:hover {
            background: rgba(227, 238, 178, 0.1);
        }

        @media (max-width: 768px) {
            .main-header {
                padding: 1rem;
            }

            .header-content {
                flex-direction: column;
                gap: 1rem;
            }

            .header-right {
                flex-direction: column;
                gap: 1rem;
            }

            .nav-links {
                flex-direction: column;
                gap: 0.5rem;
            }

            .main-container {
                padding: 1rem;
            }

            .search-box {
                flex-direction: column;
            }

            .action-btn {
                padding: 0.4rem 0.8rem;
                font-size: 0.9rem;
            }
        }
    </style>
</head>
<body>
    <!-- Header Section -->
    <header class="main-header">
        <div class="header-content">
            <a href="dashboard.jsp" class="logo">
                <i class="fas fa-book"></i>
                PahanaEdu Bookshop
            </a>
            <div class="header-right">
                
                <nav class="nav-links">
                    <a href="start_selling.jsp" class="nav-link"> Start Selling</a>
                    <a href="add_customer.jsp" class="nav-link">Add Customers</a>
                                         <a href="view_customers.jsp" class="nav-link">View Customers</a>
                    <a href="add_item.jsp" class="nav-link">Add Items</a>

                     <a href="view_items.jsp" class="nav-link">View Items</a>
                    <form action="logout.jsp" method="POST" style="display: inline;">
                        <button type="submit" class="logout-btn">
                            <i class="fas fa-sign-out-alt"></i> Logout
                        </button>
                    </form>
                </nav>
            </div>
        </div>
    </header>

    <!-- Main Content -->
    <div class="main-container">
        <div class="page-title">
            <i class="fas fa-users"></i>
            <h2>Customer List</h2>
        </div>

        <div class="search-box">
            <input type="text" id="search" class="search-input" placeholder="Search by name or phone..." />
            <button class="btn search-btn" onclick="searchCustomers()">
                <i class="fas fa-search"></i> Search
            </button>
            <button class="btn clear-btn" onclick="document.getElementById('search').value=''; loadCustomers();">
                <i class="fas fa-times"></i> Clear
            </button>
        </div>

        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Contact</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody id="tableBody"></tbody>
            </table>
        </div>

        <a href="dashboard.jsp" class="back-link">
            <i class="fas fa-arrow-left"></i> Back to Dashboard
        </a>
    </div>

    <!-- Edit Modal -->
    <div class="modal" id="editModal">
        <div class="modal-content">
            <span class="close-btn" onclick="closeEditModal()">&times;</span>
            <div class="modal-header">Edit Customer</div>
            <form onsubmit="updateCustomer(event)">
                <div class="form-group">
                    <label><i class="fas fa-user"></i> Name</label>
                    <input type="text" id="editName" required />
                </div>
                <div class="form-group">
                    <label><i class="fas fa-envelope"></i> Email</label>
                    <input type="email" id="editEmail" required />
                </div>
                <div class="form-group">
                    <label><i class="fas fa-phone"></i> Contact</label>
                    <input type="text" id="editContact" required />
                </div>
                <div class="modal-footer">
                    <button type="submit" class="btn search-btn">
                        <i class="fas fa-save"></i> Update
                    </button>
                    <button type="button" class="btn clear-btn" onclick="closeEditModal()">
                        <i class="fas fa-times"></i> Cancel
                    </button>
                </div>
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

    <script>
       

        // Original JavaScript functions with some enhancements
        let editingId = null;

        function loadCustomers(search = '') {
            const tableBody = document.getElementById("tableBody");
            tableBody.innerHTML = '<tr><td colspan="5" style="text-align: center;">Loading...</td></tr>';

            fetch(`http://localhost:8080/bookshop_backend/api/customers${search ? "?search="+encodeURIComponent(search) : ""}`)
                .then(res => res.json())
                .then(customers => {
                    if (customers.length === 0) {
                        tableBody.innerHTML = '<tr><td colspan="5" style="text-align: center;">No customers found</td></tr>';
                        return;
                    }

                    let rows = customers.map(c =>
                        `<tr>
                            <td>${c.id}</td>
                            <td>${c.name}</td>
                            <td>${c.email}</td>
                            <td>${c.contact}</td>
                            <td>
                                <button class="action-btn edit-btn" onclick="showEditModal(${c.id}, '${encodeURIComponent(c.name)}', '${encodeURIComponent(c.email)}', '${encodeURIComponent(c.contact)}')">
                                    <i class="fas fa-edit"></i> Edit
                                </button>
                                <button class="action-btn delete-btn" onclick="deleteCustomer(${c.id})">
                                    <i class="fas fa-trash"></i> Delete
                                </button>
                                <button class="action-btn history-btn" onclick="viewOrderHistory(${c.id}, '${encodeURIComponent(c.name)}')">
                                    <i class="fas fa-history"></i> History
                                </button>
                            </td>
                        </tr>`
                    ).join('');
                    tableBody.innerHTML = rows;
                })
                .catch(() => {
                    tableBody.innerHTML = '<tr><td colspan="5" style="text-align: center; color: #ff4444;">Failed to load customers</td></tr>';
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
</body>
</html>

