<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Log in</title>

<style>
    /* General reset */
    body {
            font-family: 'Segoe UI', sans-serif;
            margin: 0;
            padding: 0;
            background: #f0ece3;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
    
    

    /* Center the form on the page */
    .login-container {
        display: flex;
        justify-content: center;
        align-items: center;
        border-radius: 20px;
        background-color: #f4f7fc;
    }

    .login-box {
        background: linear-gradient(135deg, #fff7ed, #e4d3ba);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 8px 24px rgba(0,0,0,0.2);
            text-align: center;
            width: 350px;
    }

    .login-box h2 {
        text-align: center;
        color: #3e2723;
        margin-bottom: 50px;
        font-size: 24px;
    }

    label {
        display: block;
        margin-bottom: 8px;
        
        color: #555;
    }

    input[type="email"],
    input[type="password"] {
        width: 100%;
        padding: 12px;
        margin-bottom: 20px;
        border: 1px solid #ccc;
        border-radius: 5px;
        font-size: 16px;
        box-sizing: border-box;
        background-color: #f9f9f9;
        transition: border-color 0.3s;
    }

    input[type="email"]:focus,
    input[type="password"]:focus {
        border-color: #d4af37;
        outline: none;
    }

    button {
        margin-top: 20px;
            padding: 10px 20px;
            background: #3e2723;
            color: white;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            transition: all 0.3s ease-in-out;
    }

    button:hover {
        background: #f7c04a;
            color: #3e2723;
    }

    .error-message {
        color: red;
        text-align: center;
        margin-top: 15px;
        font-size: 14px;
    }

</style>

</head>
<body>

<div class="login-container">

    <div class="login-box">
        <h2>Login</h2>
        
        <!-- Form to login -->
        <form action="StaffLoginServlet" method="post">
        
            <p><label for="email"><strong>Email:</strong></label></p>
            <input type="email" name="email" id="email" required placeholder="Enter your email">

            <p><label for="password"><strong>Password:</strong></label></p>
            <input type="password" name="password" id="password" required placeholder="Enter your password">
            
            <div class="event-planner">
            	<a href="employeeLogin.jsp">Are you an Event Planner? Login Here</a>
            </div>
            
            <button type="submit">Login</button>
            
            <!-- Error message (if any) -->
            <div class="error-message">
                <!-- Display any login error messages here -->
                <% if(request.getAttribute("error") != null) { %>
                    <%= request.getAttribute("error") %>
                <% } %>
            </div>
        
        </form>
    </div>
</div>

</body>
</html>
