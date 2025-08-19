<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Start Selling | PahanaEdu Bookshop</title>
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

        /* Header Styles */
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

        .user-name {
            font-weight: bold;
            font-size: 0.9rem;
        }

        .current-time {
            font-size: 0.8rem;
            opacity: 0.8;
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

        /* Main Container Styles */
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

        /* Cart Button Styles */
        #viewCartBtn {
            position: fixed;
            bottom: 2rem;
            right: 2rem;
            background: #71C0BB;
            color: white;
            border: none;
            padding: 1rem 2rem;
            border-radius: 50px;
            font-size: 1rem;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
            transition: all 0.3s ease;
            z-index: 1000;
        }

        #viewCartBtn:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
            background: #4E6688;
        }

        #cartCount {
            background: #E3EEB2;
            color: #332D56;
            padding: 0.2rem 0.6rem;
            border-radius: 20px;
            font-weight: bold;
            font-size: 0.9rem;
            min-width: 1.5rem;
            text-align: center;
        }

        /* Search and Filter Box Styles */
        .search-filter {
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
            padding-left: 2.5rem;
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

        .filter-select {
            padding: 0.8rem;
            border: 2px solid #E3EEB2;
            border-radius: 8px;
            font-size: 1rem;
            background-color: white;
            cursor: pointer;
            min-width: 150px;
        }

        .filter-select:focus {
            outline: none;
            border-color: #71C0BB;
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

        .quantity-input {
            width: 80px;
            padding: 0.5rem;
            border: 2px solid #E3EEB2;
            border-radius: 5px;
            text-align: center;
            font-size: 1rem;
        }

        .quantity-input:focus {
            outline: none;
            border-color: #71C0BB;
            box-shadow: 0 0 0 3px rgba(113, 192, 187, 0.2);
        }

        .add-cart-btn {
            background: #71C0BB;
            color: white;
            border: none;
            padding: 0.5rem 1rem;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
        }

        .add-cart-btn:hover {
            background: #4E6688;
            transform: translateY(-2px);
        }

        .add-cart-btn:disabled {
            background: #ccc;
            cursor: not-allowed;
            transform: none;
        }

        /* Toast Notification */
        .toast {
            position: fixed;
            top: 2rem;
            right: 2rem;
            background: #71C0BB;
            color: white;
            padding: 1rem 2rem;
            border-radius: 8px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
            display: none;
            z-index: 1001;
            animation: slideIn 0.3s ease;
        }

        @keyframes slideIn {
            from {
                transform: translateX(100%);
                opacity: 0;
            }
            to {
                transform: translateX(0);
                opacity: 1;
            }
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

            .search-filter {
                flex-direction: column;
            }

            #viewCartBtn {
                bottom: 1rem;
                right: 1rem;
                padding: 0.8rem 1.5rem;
            }

            .table-container {
                padding: 0.5rem;
            }

            th, td {
                padding: 0.8rem;
                font-size: 0.9rem;
            }

            .quantity-input {
                width: 60px;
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

    <!-- Toast Notification -->
    <div id="toast" class="toast"></div>

    <!-- Cart Button -->
    <button id="viewCartBtn" onclick="viewCart()">
        <i class="fas fa-shopping-cart"></i>
        View Cart
        <span id="cartCount">0</span>
    </button>

    <!-- Main Content -->
    <div class="main-container">
        <div class="page-title">
            <i class="fas fa-cash-register"></i>
            <h2>Start Selling</h2>
        </div>

        <div class="search-filter">
            <input 
                type="text" 
                id="search" 
                class="search-input" 
                placeholder="Search items..." 
                oninput="loadItems()"
            />
            <select id="filterCategory" class="filter-select" onchange="filterItems()">
                <option value="all">All Categories</option>
                <option value="stationary">Stationary</option>
                <option value="books">Books</option>
                <option value="other">Other</option>
            </select>
            <button class="btn clear-btn" onclick="document.getElementById('search').value=''; document.getElementById('filterCategory').value='all'; loadItems();">
                <i class="fas fa-times"></i> Clear
            </button>
        </div>

        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Category</th>
                        <th>Name</th>
                        <th>Price/Unit</th>
                        <th>Available</th>
                        <th>Quantity</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody id="tableBody"></tbody>
            </table>
        </div>

        <a href="dashboard.jsp" class="back-link">
            <i class="fas fa-arrow-left"></i> Back to Dashboard
        </a>
    </div>

    <script>


        // Cart management
        let cart = {};

        function showToast(message) {
            const toast = document.getElementById('toast');
            toast.innerHTML = `<i class="fas fa-check-circle"></i> ${message}`;
            toast.style.display = 'block';
            setTimeout(() => {
                toast.style.display = 'none';
            }, 3000);
        }

        function loadItems() {
            const tableBody = document.getElementById("tableBody");
            tableBody.innerHTML = '<tr><td colspan="7" style="text-align: center;">Loading...</td></tr>';

            const search = document.getElementById("search").value;
            const category = document.getElementById("filterCategory").value;
            let url = "http://localhost:8080/bookshop_backend/api/items?";
            
            if (search) url += "search=" + encodeURIComponent(search) + "&";
            if (category && category !== "all") url += "category=" + encodeURIComponent(category);

            fetch(url)
                .then(res => res.json())
                .then(items => {
                    if (items.length === 0) {
                        tableBody.innerHTML = '<tr><td colspan="7" style="text-align: center;">No items found</td></tr>';
                        return;
                    }

                    let rows = items.map(i => {
                        const maxQuantity = parseInt(i.quantity);
                        const disabled = maxQuantity === 0;
                        return `<tr>
                            <td>${i.id}</td>
                            <td>${i.category}</td>
                            <td>${i.name}</td>
                            <td>Rs.${parseFloat(i.pricePerUnit).toFixed(2)}</td>
                            <td>${i.quantity}</td>
                            <td>
                                <input type="number" 
                                    min="1" 
                                    max="${maxQuantity}" 
                                    id="qty-${i.id}" 
                                    class="quantity-input" 
                                    value="1" 
                                    ${disabled ? 'disabled' : ''}
                                />
                            </td>
                            <td>
                                <button class="add-cart-btn" 
                                    onclick="addToCart(${i.id}, '${encodeURIComponent(i.name)}', '${encodeURIComponent(i.category)}', ${i.pricePerUnit}, ${maxQuantity})"
                                    ${disabled ? 'disabled' : ''}
                                >
                                    <i class="fas fa-cart-plus"></i>
                                    Add to Cart
                                </button>
                            </td>
                        </tr>`;
                    }).join('');
                    tableBody.innerHTML = rows;
                })
                .catch(() => {
                    tableBody.innerHTML = '<tr><td colspan="7" style="text-align: center; color: #ff4444;">Failed to load items</td></tr>';
                });
        }

        function addToCart(id, name, category, price, maxQty) {
            const qtyInput = document.getElementById("qty-" + id);
            let qty = parseInt(qtyInput.value);

            if (isNaN(qty) || qty <= 0) {
                showToast("Please enter a valid quantity");
                return;
            }

            if (qty > maxQty) {
                showToast("Quantity exceeds available stock");
                qtyInput.value = maxQty;
                return;
            }

            if (cart[id]) {
                if (cart[id].quantity + qty > maxQty) {
                    showToast("Total quantity in cart exceeds available stock");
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

            showToast(`Added ${decodeURIComponent(name)} to cart!`);
            updateCartCount();
        }

        function updateCartCount() {
            let count = Object.values(cart).reduce((sum, item) => sum + item.quantity, 0);
            document.getElementById("cartCount").innerText = count;
            localStorage.setItem("bookshop_cart", JSON.stringify(cart));
        }

        function viewCart() {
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

        function filterItems() {
            loadItems();
        }

        window.onload = function() {
            loadCartFromStorage();
            loadItems();
        };
    </script>
</body>
</html>

