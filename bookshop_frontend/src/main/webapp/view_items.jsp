<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="true" %>

<!DOCTYPE html>
<html>
<head>
    <title>View Items | Bookshop</title>
    <style>
        table { border-collapse: collapse; width: 95%; margin: 20px 0;}
        th, td {border: 1px solid #ccc; padding: 10px;}
        th {background: #eee;}
        tr:hover {background: #f8f8f8;}
        .action-btn {margin: 0 4px; padding: 4px 10px; border-radius: 3px; border: none; cursor: pointer;}
        .edit-btn {background: #4caf50; color: #fff;}
        .delete-btn {background: #f44336; color: #fff;}
        .search-box {margin-top: 20px;}
        .modal { display: none; position: fixed; top: 0; left:0; width: 100vw; height: 100vh; background: rgba(0,0,0,0.2); justify-content: center; align-items: center;}
        .modal-content { background: #fff; padding: 24px; border-radius: 6px; min-width: 320px;}
        .modal-header {font-weight: bold; margin-bottom: 10px;}
        .close-btn {float: right; cursor: pointer; font-weight: bold;}
    </style>
    <script>
        let editingId = null;
        function loadItems() {
            const search = document.getElementById("search").value;
            const category = document.getElementById("filterCategory").value;
            let url = "http://localhost:8080/bookshop_backend/api/items?";
            if (search) url += "search=" + encodeURIComponent(search) + "&";
            if (category && category !== "all") url += "category=" + encodeURIComponent(category);
            fetch(url)
                .then(res => res.json())
                .then(items => {
                    let rows = items.map(i =>
                        `<tr>
                            <td>${i.id}</td>
                            <td>${i.category}</td>
                            <td>${i.name}</td>
                            <td>${i.pricePerUnit}</td>
                            <td>${i.quantity}</td>
                            <td>
                                <button class="action-btn edit-btn" onclick="showEditModal(${i.id}, '${encodeURIComponent(i.category)}', '${encodeURIComponent(i.name)}', '${i.pricePerUnit}', '${i.quantity}')">Edit</button>
                                <button class="action-btn delete-btn" onclick="deleteItem(${i.id})">Delete</button>
                            </td>
                        </tr>`
                    ).join('');
                    document.getElementById("tableBody").innerHTML = rows;
                })
                .catch(() => {
                    document.getElementById("tableBody").innerHTML = "<tr><td colspan='6'>Failed to load items.</td></tr>";
                });
        }
        function showEditModal(id, category, name, price, quantity) {
            editingId = id;
            document.getElementById("editCategory").value = decodeURIComponent(category);
            document.getElementById("editName").value = decodeURIComponent(name);
            document.getElementById("editPrice").value = price;
            document.getElementById("editQuantity").value = quantity;
            document.getElementById("editModal").style.display = "flex";
        }
        function closeEditModal() {
            editingId = null;
            document.getElementById("editModal").style.display = "none";
        }
        function updateItem(event) {
            event.preventDefault();
            let category = document.getElementById("editCategory").value;
            let name = document.getElementById("editName").value.trim();
            let price = document.getElementById("editPrice").value.trim();
            let quantity = document.getElementById("editQuantity").value.trim();
            if (!category || !name || !price || !quantity) {
                alert("All fields required!");
                return;
            }
            if (isNaN(price) || parseFloat(price) <= 0) {
                alert("Price must be a positive number!");
                return;
            }
            if (isNaN(quantity) || parseInt(quantity) <= 0) {
                alert("Quantity must be a positive integer!");
                return;
            }
            fetch(`http://localhost:8080/bookshop_backend/api/items/${editingId}`, {
                method: "PUT",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify({
                    category: category,
                    name: name,
                    pricePerUnit: price,
                    quantity: quantity
                })
            })
            .then(res => res.json())
            .then(data => {
                alert(data.message);
                closeEditModal();
                loadItems();
            })
            .catch(() => alert("Error updating item."));
        }
        function deleteItem(id) {
            if (!confirm("Are you sure you want to delete this item?")) return;
            fetch(`http://localhost:8080/bookshop_backend/api/items/${id}`, {
                method: "DELETE"
            })
            .then(res => res.json())
            .then(data => {
                alert(data.message);
                loadItems();
            })
            .catch(() => alert("Error deleting item."));
        }
        function filterItems() {
            loadItems();
        }
        window.onload = () => loadItems();
    </script>
</head>
<body>
    <h2>Items List</h2>
    <div class="search-box">
        <input type="text" id="search" placeholder="Search by item name..." oninput="loadItems()" />
        <select id="filterCategory" onchange="filterItems()">
            <option value="all">All Categories</option>
            <option value="stationary">Stationary</option>
            <option value="books">Books</option>
            <option value="other">Other</option>
        </select>
        <button onclick="document.getElementById('search').value=''; document.getElementById('filterCategory').value='all'; loadItems();">Clear</button>
    </div>
    <table>
        <thead>
            <tr>
                <th>ID</th><th>Category</th><th>Name</th><th>Price/Unit</th><th>Quantity</th><th>Actions</th>
            </tr>
        </thead>
        <tbody id="tableBody"></tbody>
    </table>
    <a href="dashboard.jsp">Back to Dashboard</a>

    <!-- Edit Modal -->
    <div class="modal" id="editModal">
        <div class="modal-content">
            <span class="close-btn" onclick="closeEditModal()">&times;</span>
            <div class="modal-header">Edit Item</div>
            <form onsubmit="updateItem(event)">
                <label>Category:
                    <select id="editCategory" required>
                        <option value="stationary">Stationary</option>
                        <option value="books">Books</option>
                        <option value="other">Other</option>
                    </select>
                </label><br/><br/>
                <label>Name: <input type="text" id="editName" required /></label><br/><br/>
                <label>Price/Unit: <input type="number" id="editPrice" step="0.01" min="0.01" required /></label><br/><br/>
                <label>Quantity: <input type="number" id="editQuantity" min="1" required /></label><br/><br/>
                <button type="submit">Update</button>
                <button type="button" onclick="closeEditModal()">Cancel</button>
            </form>
        </div>
    </div>
</body>
</html>