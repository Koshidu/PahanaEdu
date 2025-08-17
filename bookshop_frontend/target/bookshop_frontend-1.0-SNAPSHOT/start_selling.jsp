<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="true" %>

<!DOCTYPE html>
<html>
<head>
    <title>Start Selling | Bookshop</title>
    <style>
        body { font-family: Arial, sans-serif; }
        #viewCartBtn {
            position: fixed;
            top: 20px;
            right: 40px;
            background: #2196F3;
            color: #fff;
            border: none;
            padding: 12px 20px;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
        }
        .search-box {
            margin-top: 30px;
        }
        table { border-collapse: collapse; width: 95%; margin: 30px 0;}
        th, td {border: 1px solid #ccc; padding: 10px;}
        th {background: #eee;}
        tr:hover {background: #f8f8f8;}
        .add-cart-btn {background: #4caf50; color: #fff; border: none; border-radius: 3px; padding: 4px 10px; cursor: pointer;}
        .quantity-input {width: 65px;}
    </style>
    <script>
        // Simple in-memory cart
        let cart = {};

        function loadItems() {
            const search = document.getElementById("search").value;
            const category = document.getElementById("filterCategory").value;
            let url = "http://localhost:8080/bookshop_backend/api/items?";
            if (search) url += "search=" + encodeURIComponent(search) + "&";
            if (category && category !== "all") url += "category=" + encodeURIComponent(category);
            fetch(url)
                .then(res => res.json())
                .then(items => {
                    let rows = items.map(i => {
                        const maxQuantity = parseInt(i.quantity);
                        return `<tr>
                            <td>${i.id}</td>
                            <td>${i.category}</td>
                            <td>${i.name}</td>
                            <td>${i.pricePerUnit}</td>
                            <td>${i.quantity}</td>
                            <td>
                                <input type="number" min="1" max="${maxQuantity}" id="qty-${i.id}" class="quantity-input" value="1" \${maxQuantity===0 ? 'disabled' : ''}/>
                            </td>
                            <td>
                                <button class="add-cart-btn" onclick="addToCart(${i.id}, '${encodeURIComponent(i.name)}', '${encodeURIComponent(i.category)}', ${i.pricePerUnit}, ${maxQuantity})" \${maxQuantity===0 ? 'disabled' : ''}>Add to Cart</button>
                            </td>
                        </tr>`;
                    }).join('');
                    document.getElementById("tableBody").innerHTML = rows;
                })
                .catch(() => {
                    document.getElementById("tableBody").innerHTML = "<tr><td colspan='7'>Failed to load items.</td></tr>";
                });
        }

        function addToCart(id, name, category, price, maxQty) {
            const qtyInput = document.getElementById("qty-" + id);
            let qty = parseInt(qtyInput.value);
            if (isNaN(qty) || qty <= 0) {
                alert("Please enter a valid quantity.");
                return;
            }
            if (qty > maxQty) {
                alert("Quantity exceeds available stock.");
                qtyInput.value = maxQty;
                return;
            }
            if (cart[id]) {
                if (cart[id].quantity + qty > maxQty) {
                    alert("Total quantity in cart exceeds available stock.");
                    return;
                }
                cart[id].quantity += qty;
            } else {
                cart[id] = {
                    id: id,
                    name: decodeURIComponent(name),
                    category: decodeURIComponent(category),
                    price: price,
                    quantity: qty,
                    max: maxQty
                };
            }
            alert("Added to cart!");
            updateCartCount();
        }

        function updateCartCount() {
            let count = Object.values(cart).reduce((sum, item) => sum + item.quantity, 0);
            document.getElementById("cartCount").innerText = count;
            // Save cart to localStorage for persistence between pages
            localStorage.setItem("bookshop_cart", JSON.stringify(cart));
        }

        function viewCart() {
            // Save cart before redirect
            localStorage.setItem("bookshop_cart", JSON.stringify(cart));
            window.location.href = "cart.jsp";
        }

        function loadCartFromStorage() {
            const stored = localStorage.getItem("bookshop_cart");
            if (stored) {
                cart = JSON.parse(stored);
                updateCartCount();
            }
        }

        function filterItems() { loadItems(); }

        window.onload = function() {
            loadCartFromStorage();
            loadItems();
        };
    </script>
</head>
<body>
    <button id="viewCartBtn" onclick="viewCart()">View Cart (<span id="cartCount">0</span>)</button>
    <h2>Start Selling - Items List</h2>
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
                <th>ID</th><th>Category</th><th>Name</th><th>Price/Unit</th><th>Available</th><th>Qty</th><th>Action</th>
            </tr>
        </thead>
        <tbody id="tableBody"></tbody>
    </table>
    <a href="dashboard.jsp">Back to Dashboard</a>
</body>
</html>