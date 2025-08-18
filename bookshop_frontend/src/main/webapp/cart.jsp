<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="true" %>

<!DOCTYPE html>
<html>
<head>
    <title>Cart | Bookshop</title>
    <style>
        body { font-family: Arial, sans-serif; }
        table { border-collapse: collapse; width: 90%; margin: 30px 0;}
        th, td {border: 1px solid #ccc; padding: 10px;}
        th {background: #eee;}
        tr:hover {background: #f8f8f8;}
        .remove-btn {background: #f44336; color: #fff; border: none; border-radius: 3px; padding: 4px 10px; cursor: pointer;}
        .qty-input {width: 60px;}
        .checkout-btn {background: #4caf50; color: #fff; border: none; border-radius: 5px; padding: 10px 24px; margin-top: 10px; font-size: 16px; cursor: pointer;}
        .modal { display: none; position: fixed; top: 0; left:0; width: 100vw; height: 100vh; background: rgba(0,0,0,0.2); justify-content: center; align-items: center;}
        .modal-content { background: #fff; padding: 30px; border-radius: 6px; min-width: 350px;}
        .modal-header {font-weight: bold; margin-bottom: 10px;}
        .close-btn {float: right; cursor: pointer; font-weight: bold;}
        .hidden { display: none; }
    </style>
    <script>
        let cart = {};
        let customer = null;

        function loadCartFromStorage() {
            const stored = localStorage.getItem("bookshop_cart");
            if (stored) {
                cart = JSON.parse(stored);
            }
        }
        function saveCartToStorage() {
            localStorage.setItem("bookshop_cart", JSON.stringify(cart));
        }
        function renderCart() {
            let rows = '';
            let subtotal = 0;
            for (let id in cart) {
                let item = cart[id];
                let price = item.price * item.quantity;
                subtotal += price;
                rows += `<tr>
                    <td>${item.name}</td>
                    <td>${item.category}</td>
                    <td>
                        <input type="number" class="qty-input" min="1" max="${item.max}" value="${item.quantity}" onchange="changeQty(${id}, this.value)" />
                    </td>
                    <td>${item.price}</td>
                    <td>${price.toFixed(2)}</td>
                    <td>
                        <button class="remove-btn" onclick="removeItem(${id})">Remove</button>
                    </td>
                </tr>`;
            }
            document.getElementById("cartBody").innerHTML = rows || "<tr><td colspan='6'>Cart is empty.</td></tr>";
            document.getElementById("subtotal").innerText = subtotal.toFixed(2);
        }
        function changeQty(id, value) {
            value = parseInt(value);
            if (!value || value < 1) value = 1;
            if (value > cart[id].max) value = cart[id].max;
            cart[id].quantity = value;
            saveCartToStorage();
            renderCart();
        }
        function removeItem(id) {
            delete cart[id];
            saveCartToStorage();
            renderCart();
        }
        function checkout() {
            if (Object.keys(cart).length === 0) {
                alert("Cart is empty!");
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
        function closeCheckoutModal() {
            document.getElementById("checkoutModal").style.display = "none";
        }
        function buildOrderSummary() {
            let html = "<table style='width:100%'><tr><th>Item</th><th>Qty</th><th>Unit Price</th><th>Total</th></tr>";
            let subtotal = 0;
            for (let id in cart) {
                let item = cart[id];
                let price = item.price * item.quantity;
                subtotal += price;
                html += `<tr><td>${item.name}</td><td>${item.quantity}</td><td>${item.price}</td><td>${price.toFixed(2)}</td></tr>`;
            }
            html += `<tr><td colspan='3' style='text-align:right'><b>Subtotal</b></td><td><b>${subtotal.toFixed(2)}</b></td></tr></table>`;
            return html;
        }
        function lookupCustomer() {
            let contact = document.getElementById("customerContact").value.trim();
            if (!contact) return;
            fetch(`http://localhost:8080/bookshop_backend/api/orders/customer-by-contact?contact=${encodeURIComponent(contact)}`)
                .then(res => {
                    if (res.ok) return res.json();
                    else throw new Error();
                })
                .then(data => {
                    customer = data;
                    document.getElementById("customerInfo").classList.remove("hidden");
                    document.getElementById("customerFoundMsg").classList.remove("hidden");
                    document.getElementById("customerFoundMsg").innerHTML = "Customer: <b>" + data.name + "</b>";
                    document.getElementById("customerNameField").classList.add("hidden");
                    document.getElementById("customerEmailField").classList.add("hidden");
                })
                .catch(() => {
                    customer = null;
                    document.getElementById("customerInfo").classList.remove("hidden");
                    document.getElementById("customerFoundMsg").classList.add("hidden");
                    document.getElementById("customerNameField").classList.remove("hidden");
                    document.getElementById("customerEmailField").classList.remove("hidden");
                });
        }
        function completeOrder() {
            let contact = document.getElementById("customerContact").value.trim();
            let name = document.getElementById("customerName").value.trim();
            let email = document.getElementById("customerEmail").value.trim();
            let isNew = !customer;
            if (!contact) { alert("Enter contact number!"); return; }
            if (isNew && (!name || !email)) { alert("Enter name and email!"); return; }
            let items = Object.values(cart).map(item => ({
                id: item.id,
                name: item.name,
                category: item.category,
                pricePerUnit: item.price,
                quantity: item.quantity
            }));
            let total = items.reduce((sum, i) => sum + (i.pricePerUnit * i.quantity), 0);
            let payload = {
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
            })
            .catch(() => {
                alert("Order failed. Try again!");
            });
        }
        function showBill(data) {
            let html = `<h2>Bill</h2>
            <p>Order ID: #${data.orderId}</p>
            <p>Customer: ${data.customerName}</p>
            <table style='width:100%'><tr><th>Item</th><th>Qty</th><th>Unit Price</th><th>Total</th></tr>`;
            let subtotal = 0;
            for (let i of data.items) {
                let price = i.pricePerUnit * i.quantity;
                subtotal += price;
                html += `<tr><td>${i.name}</td><td>${i.quantity}</td><td>${i.pricePerUnit}</td><td>${price.toFixed(2)}</td></tr>`;
            }
            html += `<tr><td colspan='3' style='text-align:right'><b>Total</b></td><td><b>${subtotal.toFixed(2)}</b></td></tr></table>`;
            document.getElementById("billModalContent").innerHTML = html;
            document.getElementById("billModal").style.display = "flex";
        }
        function closeBillModal() {
            document.getElementById("billModal").style.display = "none";
        }
        window.onload = function() {
            loadCartFromStorage();
            renderCart();
        }
    </script>
</head>
<body>
    <h2>Your Cart</h2>
    <table>
        <thead>
            <tr>
                <th>Name</th><th>Category</th><th>Quantity</th><th>Price/Unit</th><th>Total</th><th>Action</th>
            </tr>
        </thead>
        <tbody id="cartBody"></tbody>
    </table>
    <div>
        <b>Subtotal: $<span id="subtotal">0.00</span></b>
    </div>
    <button class="checkout-btn" onclick="checkout()">Checkout</button>
    <a href="start_selling.jsp" style="margin-left:20px;">Back to Start Selling</a>

    <!-- Checkout Modal -->
    <div class="modal" id="checkoutModal">
        <div class="modal-content">
            <span class="close-btn" onclick="closeCheckoutModal()">&times;</span>
            <div class="modal-header">Order Summary</div>
            <div id="orderSummary"></div>
            <div style="margin-top:20px;">
                <label>Customer Contact Number: <input type="text" id="customerContact" onblur="lookupCustomer()" /></label>
                <div id="customerInfo" class="hidden">
                    <span id="customerFoundMsg" class="hidden"></span>
                    <div id="customerNameField" class="hidden">
                        <label>Name: <input type="text" id="customerName" /></label>
                    </div>
                    <div id="customerEmailField" class="hidden">
                        <label>Email: <input type="email" id="customerEmail" /></label>
                    </div>
                </div>
            </div>
            <button class="checkout-btn" style="margin-top:15px;" onclick="completeOrder()">Complete Order</button>
        </div>
    </div>

    <!-- Bill Modal -->
    <div class="modal" id="billModal">
        <div class="modal-content">
            <span class="close-btn" onclick="closeBillModal()">&times;</span>
            <div id="billModalContent"></div>
        </div>
    </div>
</body>
</html>