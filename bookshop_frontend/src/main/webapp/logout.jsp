<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%
    // Invalidate the current session
    HttpSession currentSession = request.getSession(false);
    if (currentSession != null) {
        currentSession.invalidate();
    }
    
    // Clear any session cookies
    jakarta.servlet.http.Cookie[] cookies = request.getCookies();
    if (cookies != null) {
        for (jakarta.servlet.http.Cookie cookie : cookies) {
            cookie.setValue("");
            cookie.setPath("/");
            cookie.setMaxAge(0);
            response.addCookie(cookie);
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Logging Out | PahanaEdu Bookshop</title>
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
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 2rem;
        }

        .logout-container {
            background: rgba(255, 255, 255, 0.95);
            padding: 2rem;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            text-align: center;
            max-width: 400px;
            width: 90%;
            animation: fadeIn 0.5s ease-out;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .logout-icon {
            font-size: 3rem;
            color: #71C0BB;
            margin-bottom: 1rem;
        }

        .logout-title {
            color: #332D56;
            font-size: 1.5rem;
            margin-bottom: 1rem;
        }

        .logout-message {
            color: #4E6688;
            margin-bottom: 1.5rem;
            line-height: 1.6;
        }

        .logout-user {
            color: #71C0BB;
            font-size: 0.9rem;
            margin-bottom: 1rem;
        }

        .logout-time {
            color: #4E6688;
            font-size: 0.9rem;
            margin-bottom: 1.5rem;
        }

        .progress-bar {
            width: 100%;
            height: 4px;
            background: #E3EEB2;
            border-radius: 2px;
            margin-bottom: 1.5rem;
            overflow: hidden;
        }

        .progress-fill {
            height: 100%;
            background: #71C0BB;
            width: 0%;
            animation: progress 2s linear;
        }

        @keyframes progress {
            from { width: 0%; }
            to { width: 100%; }
        }

        .login-link {
            color: #71C0BB;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
        }

        .login-link:hover {
            color: #4E6688;
        }

        .copyright {
            color: rgba(227, 238, 178, 0.8);
            font-size: 0.8rem;
            margin-top: 2rem;
        }

        @media (max-width: 480px) {
            .logout-container {
                padding: 1.5rem;
            }

            .logout-icon {
                font-size: 2.5rem;
            }

            .logout-title {
                font-size: 1.3rem;
            }
        }
    </style>
</head>
<body>
    <div class="logout-container">
        <i class="fas fa-sign-out-alt logout-icon"></i>
        <h1 class="logout-title">Logging Out</h1>
        <p class="logout-user">
            <i class="fas fa-user"></i> 
        </p>
        <p class="logout-time">
            <i class="far fa-clock"></i> 
        </p>
        <p class="logout-message">Thank you for using PahanaEdu Bookshop Management System</p>
        
        <div class="progress-bar">
            <div class="progress-fill"></div>
        </div>

        <a href="login.jsp" class="login-link" id="loginLink" style="visibility: hidden;">
            <i class="fas fa-sign-in-alt"></i> Return to Login
        </a>

        <div class="copyright">
            © 2025 PahanaEdu Bookshop
        </div>
    </div>

    <script>
        // Show login link after progress bar animation
        setTimeout(() => {
            document.getElementById('loginLink').style.visibility = 'visible';
            // Automatically redirect after 2.5 seconds
            setTimeout(() => {
                window.location.href = 'login.jsp';
            }, 500);
        }, 2000);

        // Prevent going back to protected pages
        history.pushState(null, null, document.URL);
        window.addEventListener('popstate', function () {
            history.pushState(null, null, document.URL);
        });

        // Clear local storage
        localStorage.clear();
        sessionStorage.clear();
    </script>
</body>
</html>