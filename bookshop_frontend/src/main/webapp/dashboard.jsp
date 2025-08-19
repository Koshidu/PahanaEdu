<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html>
<head>
    <title>PahanaEdu Bookshop - Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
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

        .dashboard-container {
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 2rem;
        }

        .cards-section {
            display: flex;
            flex-direction: column;
            gap: 2rem;
        }

        .main-card {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 15px;
            padding: 2rem;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }

        .main-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
        }

        .main-card-content {
            flex: 1;
        }

        .main-card h2 {
            color: #332D56;
            font-size: 2rem;
            margin-bottom: 0.5rem;
        }

        .main-card p {
            color: #4E6688;
            font-size: 1.1rem;
        }

        .main-card-icon {
            background: #71C0BB;
            padding: 1.5rem;
            border-radius: 50%;
            color: white;
            font-size: 2rem;
        }

        .sub-cards-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
        }

        .sub-card {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 15px;
            padding: 1.5rem;
            cursor: pointer;
            transition: all 0.3s ease;
            text-align: center;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }

        .sub-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.15);
            background: #E3EEB2;
        }

        .sub-card-icon {
            font-size: 2rem;
            color: #71C0BB;
            margin-bottom: 1rem;
        }

        .sub-card h3 {
            color: #332D56;
            margin-bottom: 0.5rem;
        }

        .sub-card p {
            color: #4E6688;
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

            .dashboard-container {
                padding: 1rem;
            }

            .main-card {
                flex-direction: column;
                text-align: center;
                gap: 1rem;
            }

            .sub-cards-container {
                grid-template-columns: 1fr;
            }
        }
    </style>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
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

    <!-- Dashboard Content -->
    <div class="dashboard-container">
        <div class="cards-section">
            <!-- Main Card - Start Selling -->
            <div class="main-card" onclick="location.href='start_selling.jsp'">
                <div class="main-card-content">
                    <h2>Start Selling</h2>
                    <p>Begin a new transaction and process sales</p>
                </div>
                <div class="main-card-icon">
                    <i class="fas fa-cash-register"></i>
                </div>
            </div>

            <!-- Sub Cards -->
            <div class="sub-cards-container">
                <div class="sub-card" onclick="location.href='add_customer.jsp'">
                    <div class="sub-card-icon">
                        <i class="fas fa-user-plus"></i>
                    </div>
                    <h3>Add Customers</h3>
                    <p>Register new customers</p>
                </div>

                <div class="sub-card" onclick="location.href='view_customers.jsp'">
                    <div class="sub-card-icon">
                        <i class="fas fa-users"></i>
                    </div>
                    <h3>View Customers</h3>
                    <p>Manage customer database</p>
                </div>

                <div class="sub-card" onclick="location.href='add_item.jsp'">
                    <div class="sub-card-icon">
                        <i class="fas fa-book"></i>
                    </div>
                    <h3>Add Items</h3>
                    <p>Add new books to inventory</p>
                </div>

                <div class="sub-card" onclick="location.href='view_items.jsp'">
                    <div class="sub-card-icon">
                        <i class="fas fa-list"></i>
                    </div>
                    <h3>View Items</h3>
                    <p>Browse and manage inventory</p>
                </div>

                <div class="sub-card" onclick="location.href='help.jsp'">
                    <div class="sub-card-icon">
                        <i class="fas fa-question-circle"></i>
                    </div>
                    <h3>Help</h3>
                    <p>Get support and guidance</p>
                </div>
            </div>
        </div>
    </div>


</body>
</html>