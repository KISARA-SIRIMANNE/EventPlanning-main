<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
	<head>
	    <title>Employee Login</title>
	    <style>
	        body {
	            font-family: 'Segoe UI', sans-serif;
	            background-color: #eae6f0;
	            display: flex;
	            justify-content: center;
	            align-items: center;       
	            height: 100vh;
	            margin: 0;
	        }
	      
	        .login-container {
	            background: white;
	            padding: 60px;
	            border-radius: 8px;
	            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
	            width: 350px;
	        }
	        .login-header {
	            text-align: center;
	            margin-bottom: 30px;
	            color: purple;
	        }
	        .form-group {
	            margin-bottom: 20px;
	        }
	        .form-group label {
	            display: block;
	            margin-bottom: 0.5rem;
	            font-weight: 500;
	        }
	        .form-group input {
	            width: 100%;
	            padding: 10px;
	            border: 1px solid #ddd;
	            border-radius: 4px;
	            font-size: 16px;
	        }
	        .login-btn {
	            width: 100%;
	            padding: 10px;
	            background: purple;
	            color: white;
	            border: none;
	            border-radius: 4px;
	            font-size: 16px;
	            cursor: pointer;
	            transition: all 0.3s;
	        }
	        .login-btn:hover {
	           	background-color: #9354f1;
	        }
	        .error-message {
	            color: #e74c3c;
	            text-align: center;
	            margin-top: 1rem;
	        }
	    </style>
	</head>
	<body>
	    <div class="login-container">
	        <h2 class="login-header">Employee Login</h2>
	        
	        <form action="employeeLoginServlet" method="POST">
	            <div class="form-group">
	                <label for="username">email</label>
	                <input type="text" id="username" name="email" required placeholder="Enter your username">
	            </div>
	            
	            <div class="form-group">
	                <label for="password">Password</label>
	                <input type="password" id="password" name="password" required placeholder="Enter your password">
	            </div>
	            
	            <button type="submit" class="login-btn">Login</button>
	           
	        </form>
	    </div>
	    
	   <c:if test="${param.loginstatus == 'failed'}">
		    <script>
		        alert('Invalid credentials. Please try again!');
		        document.querySelector('input[name="password"]').style.borderColor = 'red';
		    </script>
		</c:if>
	</body>
</html>