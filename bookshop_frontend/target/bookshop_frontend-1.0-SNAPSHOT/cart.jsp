<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Shopping Cart | PahanaEdu Bookshop</title>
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

        /* Cart Table Styles */
        .cart-container {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 15px;
            padding: 1.5rem;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            overflow-x: auto;
        }

        .cart-table {
            width: 100%;
            border-collapse: collapse;
        }

        .cart-table th, 
        .cart-table td {
            padding: 1rem;
            text-align: left;
            border-bottom: 1px solid #E3EEB2;
        }

        .cart-table th {
            background: #332D56;
            color: #E3EEB2;
            font-weight: 600;
        }

        .cart-table tr:hover {
            background: rgba(113, 192, 187, 0.1);
        }

        .qty-input {
            width: 80px;
            padding: 0.5rem;
            border: 2px solid #E3EEB2;
            border-radius: 5px;
            text-align: center;
            font-size: 1rem;
        }

        .qty-input:focus {
            outline: none;
            border-color: #71C0BB;
            box-shadow: 0 0 0 3px rgba(113, 192, 187, 0.2);
        }

        .remove-btn {
            background: #ff4444;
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

        .remove-btn:hover {
            background: #cc0000;
            transform: translateY(-2px);
        }

        .subtotal-section {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 15px;
            padding: 1.5rem;
            margin-top: 1rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }

        .subtotal-text {
            color: #332D56;
            font-size: 1.2rem;
            font-weight: bold;
        }

        .checkout-btn {
            background: #71C0BB;
            color: white;
            border: none;
            padding: 1rem 2rem;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
        }

        .checkout-btn:hover {
            background: #4E6688;
            transform: translateY(-2px);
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
            max-width: 600px;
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

        .customer-info {
            margin-top: 1.5rem;
            padding: 1rem;
            background: #f8f9fa;
            border-radius: 8px;
        }

        .customer-found-msg {
            color: #71C0BB;
            font-weight: 500;
            margin-bottom: 1rem;
        }

        .hidden {
            display: none;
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

            .cart-container {
                padding: 0.5rem;
            }

            .cart-table th,
            .cart-table td {
                padding: 0.8rem;
                font-size: 0.9rem;
            }

            .qty-input {
                width: 60px;
            }

            .subtotal-section {
                flex-direction: column;
                gap: 1rem;
                text-align: center;
            }

            .modal-content {
                padding: 1.5rem;
                margin: 1rem;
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

    <!-- Main Content -->
    <div class="main-container">
        <div class="page-title">
            <i class="fas fa-shopping-cart"></i>
            <h2>Your Shopping Cart</h2>
        </div>

        <div class="cart-container">
            <table class="cart-table">
                <thead>
                    <tr>
                        <th>Item</th>
                        <th>Category</th>
                        <th>Quantity</th>
                        <th>Price/Unit</th>
                        <th>Total</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody id="cartBody"></tbody>
            </table>
        </div>

        <div class="subtotal-section">
            <div class="subtotal-text">
                Subtotal: Rs.<span id="subtotal">0.00</span>
            </div>
            <div>
                <button class="checkout-btn" onclick="checkout()">
                    <i class="fas fa-cash-register"></i> Proceed to Checkout
                </button>
            </div>
        </div>

        <a href="start_selling.jsp" class="back-link">
            <i class="fas fa-arrow-left"></i> Continue Shopping
        </a>
    </div>

    <!-- Checkout Modal -->
    <div class="modal" id="checkoutModal">
        <div class="modal-content">
            <span class="close-btn" onclick="closeCheckoutModal()">&times;</span>
            <div class="modal-header">
                <i class="fas fa-clipboard-check"></i> Order Summary
            </div>
            <div id="orderSummary"></div>
            
            <div class="form-group" style="margin-top:20px;">
                <label for="customerContact">
                    <i class="fas fa-phone"></i> Customer Contact Number
                </label>
                <input type="text" id="customerContact" onblur="lookupCustomer()" placeholder="Enter contact number" />
            </div>

            <div id="customerInfo" class="customer-info hidden">
                <div id="customerFoundMsg" class="customer-found-msg hidden"></div>
                
                <div id="customerNameField" class="form-group hidden">
                    <label for="customerName">
                        <i class="fas fa-user"></i> Customer Name
                    </label>
                    <input type="text" id="customerName" placeholder="Enter customer name" />
                </div>
                
                <div id="customerEmailField" class="form-group hidden">
                    <label for="customerEmail">
                        <i class="fas fa-envelope"></i> Customer Email
                    </label>
                    <input type="email" id="customerEmail" placeholder="Enter customer email" />
                </div>
            </div>

            <button class="checkout-btn" onclick="completeOrder()">
                <i class="fas fa-check-circle"></i> Complete Order
            </button>
        </div>
    </div>

    <!-- Bill Modal -->
    <div class="modal" id="billModal">
        <div class="modal-content">
            <span class="close-btn" onclick="closeBillModal()">&times;</span>
            <div id="billModalContent"></div>
            <button class="checkout-btn" onclick="window.location.href='dashboard.jsp'" style="margin-top: 1rem;">
                <i class="fas fa-home"></i> Return to Dashboard
            </button>
        </div>
    </div>

    
    <script>
       

        // Toast notification function
        function showToast(message, isError = false) {
            const toast = document.getElementById('toast');
            toast.innerHTML = `<i class="fas ${isError ? 'fa-exclamation-circle' : 'fa-check-circle'}"></i> ${message}`;
            toast.style.background = isError ? '#ff4444' : '#71C0BB';
            toast.style.display = 'block';
            setTimeout(() => {
                toast.style.display = 'none';
            }, 3000);
        }

        // Cart management
        let cart = {};
        let customer = null;

        function loadCartFromStorage() {
            const stored = localStorage.getItem("bookshop_cart");
            if (stored) {
                cart = JSON.parse(stored);
                renderCart();
            }
        }

        function saveCartToStorage() {
            localStorage.setItem("bookshop_cart", JSON.stringify(cart));
        }

        function renderCart() {
            const tableBody = document.getElementById("cartBody");
            let rows = '';
            let subtotal = 0;

            for (let id in cart) {
                let item = cart[id];
                let price = item.price * item.quantity;
                subtotal += price;
                rows += `
                    <tr>
                        <td>${item.name}</td>
                        <td>${item.category}</td>
                        <td>
                            <input type="number" 
                                class="qty-input" 
                                min="1" 
                                max="${item.max}" 
                                value="${item.quantity}" 
                                onchange="changeQty(${id}, this.value)"
                            />
                        </td>
                        <td>Rs.${item.price.toFixed(2)}</td>
                        <td>Rs.${price.toFixed(2)}</td>
                        <td>
                            <button class="remove-btn" onclick="removeItem(${id})">
                                <i class="fas fa-trash"></i> Remove
                            </button>
                        </td>
                    </tr>
                `;
            }

            tableBody.innerHTML = rows || `
                <tr>
                    <td colspan="6" style="text-align: center; padding: 2rem;">
                        <i class="fas fa-shopping-cart" style="font-size: 2rem; color: #ccc; margin-bottom: 1rem;"></i>
                        <br>Your cart is empty
                    </td>
                </tr>
            `;
            
            document.getElementById("subtotal").innerText = subtotal.toFixed(2);
        }

        function changeQty(id, value) {
            value = parseInt(value);
            if (!value || value < 1) {
                value = 1;
                showToast("Quantity cannot be less than 1", true);
            }
            if (value > cart[id].max) {
                value = cart[id].max;
                showToast("Quantity cannot exceed available stock", true);
            }
            cart[id].quantity = value;
            saveCartToStorage();
            renderCart();
        }

        function removeItem(id) {
            const itemName = cart[id].name;
            delete cart[id];
            saveCartToStorage();
            renderCart();
            showToast(`${itemName} removed from cart`);
        }

        function checkout() {
            if (Object.keys(cart).length === 0) {
                showToast("Cart is empty!", true);
                return;
            }
            document.getElementById("checkoutModal").style.display = "flex";
            document.getElementById("orderSummary").innerHTML = buildOrderSummary();
            document.getElementById("customerContact").value = "";
            document.getElementById("customerName").value = "";
            document.getElementById("customerEmail").value = "";
            document.getElementById("customerInfo").classList.add("hidden");
            document.getElementById("customerNameField").classList.add("hidden");
            document.getElementById("customerEmailField").classList.add("hidden");
            document.getElementById("customerFoundMsg").classList.add("hidden");
            customer = null;
        }

        function buildOrderSummary() {
            let html = `
                <div class="order-summary-table">
                    <table style="width:100%; border-collapse: collapse;">
                        <tr>
                            <th style="padding: 0.8rem; text-align: left; border-bottom: 2px solid #E3EEB2;">Item</th>
                            <th style="padding: 0.8rem; text-align: center; border-bottom: 2px solid #E3EEB2;">Qty</th>
                            <th style="padding: 0.8rem; text-align: right; border-bottom: 2px solid #E3EEB2;">Unit Price</th>
                            <th style="padding: 0.8rem; text-align: right; border-bottom: 2px solid #E3EEB2;">Total</th>
                        </tr>
            `;

            let subtotal = 0;
            for (let id in cart) {
                let item = cart[id];
                let price = item.price * item.quantity;
                subtotal += price;
                html += `
                    <tr>
                        <td style="padding: 0.8rem; text-align: left; border-bottom: 1px solid #E3EEB2;">${item.name}</td>
                        <td style="padding: 0.8rem; text-align: center; border-bottom: 1px solid #E3EEB2;">${item.quantity}</td>
                        <td style="padding: 0.8rem; text-align: right; border-bottom: 1px solid #E3EEB2;">Rs.${item.price.toFixed(2)}</td>
                        <td style="padding: 0.8rem; text-align: right; border-bottom: 1px solid #E3EEB2;">Rs.${price.toFixed(2)}</td>
                    </tr>
                `;
            }

            html += `
                <tr>
                    <td colspan="3" style="padding: 0.8rem; text-align: right; font-weight: bold;">Subtotal</td>
                    <td style="padding: 0.8rem; text-align: right; font-weight: bold;">Rs.${subtotal.toFixed(2)}</td>
                </tr>
            </table>
            </div>`;

            return html;
        }

        function lookupCustomer() {
            const contact = document.getElementById("customerContact").value.trim();
            if (!contact) return;

            fetch(`http://localhost:8080/bookshop_backend/api/orders/customer-by-contact?contact=${encodeURIComponent(contact)}`)
                .then(res => {
                    if (res.ok) return res.json();
                    throw new Error();
                })
                .then(data => {
                    customer = data;
                    document.getElementById("customerInfo").classList.remove("hidden");
                    document.getElementById("customerFoundMsg").classList.remove("hidden");
                    document.getElementById("customerFoundMsg").innerHTML = `
                        <i class="fas fa-user-check"></i> Welcome back, <b>${data.name}</b>!
                    `;
                    document.getElementById("customerNameField").classList.add("hidden");
                    document.getElementById("customerEmailField").classList.add("hidden");
                    showToast(`Customer found: ${data.name}`);
                })
                .catch(() => {
                    customer = null;
                    document.getElementById("customerInfo").classList.remove("hidden");
                    document.getElementById("customerFoundMsg").classList.add("hidden");
                    document.getElementById("customerNameField").classList.remove("hidden");
                    document.getElementById("customerEmailField").classList.remove("hidden");
                    showToast("New customer, please fill in the details", true);
                });
        }

        function completeOrder() {
            const contact = document.getElementById("customerContact").value.trim();
            const name = document.getElementById("customerName").value.trim();
            const email = document.getElementById("customerEmail").value.trim();
            const isNew = !customer;

            if (!contact) {
                showToast("Please enter contact number", true);
                return;
            }
            if (isNew && (!name || !email)) {
                showToast("Please enter name and email for new customer", true);
                return;
            }

            const items = Object.values(cart).map(item => ({
                id: item.id,
                name: item.name,
                category: item.category,
                pricePerUnit: item.price,
                quantity: item.quantity
            }));

            const total = items.reduce((sum, i) => sum + (i.pricePerUnit * i.quantity), 0);

            const payload = {
                customerId: isNew ? 0 : customer.id,
                customerName: isNew ? name : customer.name,
                customerEmail: isNew ? email : customer.email,
                customerContact: contact,
                newCustomer: isNew,
                total: total,
                items: items
            };

            fetch("http://localhost:8080/bookshop_backend/api/orders", {
                method: "POST",
                headers: {"Content-Type": "application/json"},
                body: JSON.stringify(payload)
            })
            .then(res => res.json())
            .then(data => {
                closeCheckoutModal();
                cart = {};
                saveCartToStorage();
                renderCart();
                showBill(data);
                showToast("Order completed successfully!");
            })
            .catch(() => {
                showToast("Failed to complete order. Please try again.", true);
            });
        }

        function showBill(data) {
            let html = `
                <div class="bill-header" style="text-align: center; margin-bottom: 2rem;">
                    <h2 style="color: #332D56; margin-bottom: 0.5rem;">
                        <i class="fas fa-receipt"></i> Order Receipt
                    </h2>
                    <p style="color: #4E6688;">Order ID: #${data.orderId}</p>
                    <p style="color: #4E6688;">Customer: ${data.customerName}</p>
                </div>
                <table style="width:100%; border-collapse: collapse;">
                    <tr>
                        <th style="padding: 0.8rem; text-align: left; border-bottom: 2px solid #E3EEB2;">Item</th>
                        <th style="padding: 0.8rem; text-align: center; border-bottom: 2px solid #E3EEB2;">Qty</th>
                        <th style="padding: 0.8rem; text-align: right; border-bottom: 2px solid #E3EEB2;">Unit Price</th>
                        <th style="padding: 0.8rem; text-align: right; border-bottom: 2px solid #E3EEB2;">Total</th>
                    </tr>
            `;

            let subtotal = 0;
            for (let i of data.items) {
                let price = i.pricePerUnit * i.quantity;
                subtotal += price;
                html += `
                    <tr>
                        <td style="padding: 0.8rem; text-align: left; border-bottom: 1px solid #E3EEB2;">${i.name}</td>
                        <td style="padding: 0.8rem; text-align: center; border-bottom: 1px solid #E3EEB2;">${i.quantity}</td>
                        <td style="padding: 0.8rem; text-align: right; border-bottom: 1px solid #E3EEB2;">Rs.${i.pricePerUnit.toFixed(2)}</td>
                        <td style="padding: 0.8rem; text-align: right; border-bottom: 1px solid #E3EEB2;">Rs.${price.toFixed(2)}</td>
                    </tr>
                `;
            }

            html += `
                <tr>
                    <td colspan="3" style="padding: 0.8rem; text-align: right; font-weight: bold;">Total Amount</td>
                    <td style="padding: 0.8rem; text-align: right; font-weight: bold;">Rs.${subtotal.toFixed(2)}</td>
                </tr>
            </table>
            <div style="text-align: center; margin-top: 2rem; color: #4E6688;">
                <p>Thank you for shopping with PahanaEdu Bookshop!</p>
                <p style="font-size: 0.9rem; margin-top: 0.5rem;">
                    <i class="fas fa-clock"></i> ${new Date().toLocaleString()}
                </p>
            </div>
            `;

            document.getElementById("billModalContent").innerHTML = html;
            document.getElementById("billModal").style.display = "flex";
        }

        function closeCheckoutModal() {
            document.getElementById("checkoutModal").style.display = "none";
        }

        function closeBillModal() {
            document.getElementById("billModal").style.display = "none";
            window.location.href = "dashboard.jsp";
        }

        // Initialize on page load
        window.onload = function() {
            loadCartFromStorage();
            updateTime();
        };
    </script>
</body>
</html>

