<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Help | PahanaEdu Bookshop</title>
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

        .page-title h1 {
            color: #332D56;
            font-size: 1.8rem;
        }

        .page-title i {
            color: #71C0BB;
            font-size: 2rem;
        }

        .section {
            background: rgba(255, 255, 255, 0.95);
            padding: 2rem;
            border-radius: 15px;
            margin-bottom: 1.5rem;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }

        .section h2 {
            color: #71C0BB;
            font-size: 1.4rem;
            margin-bottom: 1rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .section p {
            color: #4E6688;
            line-height: 1.6;
            margin-bottom: 1rem;
        }

        ul, ol {
            margin-left: 1.5rem;
            margin-bottom: 1rem;
            color: #4E6688;
        }

        li {
            margin-bottom: 0.5rem;
            line-height: 1.6;
        }

        code {
            background: #E3EEB2;
            color: #332D56;
            padding: 0.2rem 0.5rem;
            border-radius: 4px;
            font-family: monospace;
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

        .copyright {
            color: #E3EEB2;
            text-align: center;
            margin-top: 2rem;
            opacity: 0.8;
            font-size: 0.9rem;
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

            .section {
                padding: 1.5rem;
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

    <div class="main-container">
        <div class="page-title">
            <i class="fas fa-question-circle"></i>
            <h1>Help Center</h1>
        </div>

        <div class="section">
            <h2><i class="fas fa-info-circle"></i> Overview</h2>
            <p>
                This system lets you manage customers, inventory items, and sales in your bookshop easily. 
                You can add, edit, and delete customers and items, process sales with a cart, and view order histories for each customer.
            </p>
        </div>

        <div class="section">
            <h2><i class="fas fa-compass"></i> Navigation</h2>
            <ul>
                <li><i class="fas fa-home"></i> <b>Dashboard:</b> Main control panel for the system.</li>
                <li><i class="fas fa-users"></i> <b>View/Add Customers:</b> Manage customer records.</li>
                <li><i class="fas fa-boxes"></i> <b>View/Add Items:</b> Manage bookshop items and stock.</li>
                <li><i class="fas fa-cash-register"></i> <b>Start Selling:</b> Sell items using an interactive cart.</li>
                <li><i class="fas fa-shopping-cart"></i> <b>Cart:</b> Review and finalize customer orders.</li>
                <li><i class="fas fa-question-circle"></i> <b>Help:</b> This help page.</li>
            </ul>
        </div>

        <div class="section">
            <h2><i class="fas fa-user-cog"></i> Customer Management</h2>
            <ol>
                <li>To <b>add a new customer</b>, go to the Add Customers page and fill out the name, email, and contact fields.</li>
                <li>To <b>edit</b> or <b>delete</b> a customer, use the buttons in the customers table.</li>
                <li>Use the <b>search</b> box to find customers by name or contact.</li>
                <li>Click <b>View Order History</b> next to a customer to see their orders in a popup.</li>
            </ol>
        </div>

        <div class="section">
            <h2><i class="fas fa-box-open"></i> Item Management</h2>
            <ol>
                <li>To <b>add a new item</b>, go to Add Items and fill in all required fields (category, name, price per unit, quantity).</li>
                <li>View, edit, or delete items from the View Items page. Use the search and filter options to quickly find items.</li>
            </ol>
        </div>

        <div class="section">
            <h2><i class="fas fa-shopping-cart"></i> Sales & Cart</h2>
            <ol>
                <li>On <b>Start Selling</b>, browse or search/filter items. Select quantity and click <b>Add to Cart</b>.</li>
                <li>Click <b>View Cart</b> to see selected items. Change quantities, remove items, or proceed to checkout.</li>
                <li>At checkout, enter the customer's contact number:
                    <ul>
                        <li>If registered, their name appears. If not, enter their name and email to register.</li>
                    </ul>
                </li>
                <li>Click <b>Complete Order</b> to finalize the purchase. The order is saved to history and a bill is displayed.</li>
            </ol>
        </div>

        <div class="section">
            <h2><i class="fas fa-exclamation-triangle"></i> Common Issues</h2>
            <ul>
                <li>If a page fails to load data, check your backend API and database connection.</li>
                <li>For "Internal Server Error," ensure you have no syntax errors in your JSP or Java files, and your database tables exist.</li>
                <li>Stock will not allow selling more than available quantity.</li>
                <li>Customer contact numbers must be unique.</li>
            </ul>
        </div>

        <div class="section">
            <h2><i class="fas fa-headset"></i> Support</h2>
            <p>
                For further help or to report bugs, contact your system administrator or developer.
            </p>
        </div>

        <a href="dashboard.jsp" class="back-link">
            <i class="fas fa-arrow-left"></i> Back to Dashboard
        </a>

        <div class="copyright">
            © 2025 PahanaEdu Bookshop Management System
        </div>
    </div>


</body>
</html>