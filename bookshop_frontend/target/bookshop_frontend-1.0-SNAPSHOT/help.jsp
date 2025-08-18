<!DOCTYPE html>
<html>
<head>
    <title>Help | Bookshop Management System</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; background: #f9f9f9; }
        h1 { color: #333; }
        h2 { color: #4caf50; }
        ul, ol { margin-bottom: 20px; }
        .section { background: #fff; padding: 20px 24px; margin-bottom: 24px; border-radius: 8px; box-shadow: 0 1px 4px #ddd; }
        code { background: #eee; padding: 2px 6px; border-radius: 3px; }
        .back-link { margin-top: 24px; display: block; }
    </style>
</head>
<body>
    <h1>Bookshop Management System - Help</h1>

    <div class="section">
        <h2>Overview</h2>
        <p>
            This system lets you manage customers, inventory items, and sales in your bookshop easily. You can add, edit, and delete customers and items, process sales with a cart, and view order histories for each customer.
        </p>
    </div>

    <div class="section">
        <h2>Navigation</h2>
        <ul>
            <li><b>Dashboard</b>: Main control panel for the system.</li>
            <li><b>View/Add Customers</b>: Manage customer records.</li>
            <li><b>View/Add Items</b>: Manage bookshop items and stock.</li>
            <li><b>Start Selling</b>: Sell items using an interactive cart.</li>
            <li><b>Cart</b>: Review and finalize customer orders.</li>
            <li><b>Help</b>: This help page.</li>
        </ul>
    </div>

    <div class="section">
        <h2>Customer Management</h2>
        <ol>
            <li>To <b>add a new customer</b>, go to the Add Customers page and fill out the name, email, and contact fields.</li>
            <li>To <b>edit</b> or <b>delete</b> a customer, use the buttons in the customers table.</li>
            <li>Use the <b>search</b> box to find customers by name or contact.</li>
            <li>Click <b>View Order History</b> next to a customer to see their orders in a popup.</li>
        </ol>
    </div>

    <div class="section">
        <h2>Item Management</h2>
        <ol>
            <li>To <b>add a new item</b>, go to Add Items and fill in all required fields (category, name, price per unit, quantity).</li>
            <li>View, edit, or delete items from the View Items page. Use the search and filter options to quickly find items.</li>
        </ol>
    </div>

    <div class="section">
        <h2>Sales & Cart</h2>
        <ol>
            <li>On <b>Start Selling</b>, browse or search/filter items. Select quantity and click <b>Add to Cart</b>.</li>
            <li>Click <b>View Cart</b> to see selected items. Change quantities, remove items, or proceed to checkout.</li>
            <li>At checkout, enter the customer?s contact number:
                <ul>
                    <li>If registered, their name appears. If not, enter their name and email to register.</li>
                </ul>
            </li>
            <li>Click <b>Complete Order</b> to finalize the purchase. The order is saved to history and a bill is displayed.</li>
        </ol>
    </div>

    <div class="section">
        <h2>Common Issues</h2>
        <ul>
            <li>If a page fails to load data, check your backend API and database connection.</li>
            <li>For ?Internal Server Error,? ensure you have no syntax errors in your JSP or Java files, and your database tables exist.</li>
            <li>Stock will not allow selling more than available quantity.</li>
            <li>Customer contact numbers must be unique.</li>
        </ul>
    </div>

    <div class="section">
        <h2>Support</h2>
        <p>
            For further help or to report bugs, contact your system administrator or developer.<br>
            <span style="color: #888;">© 2025 Bookshop Management System</span>
        </p>
    </div>

    <a href="dashboard.jsp" class="back-link">? Back to Dashboard</a>
</body>
</html>