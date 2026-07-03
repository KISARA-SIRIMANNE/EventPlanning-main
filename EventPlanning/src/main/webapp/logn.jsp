<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Insert title here</title>
	
<style>
		
body {
    font-family: 'Arial', sans-serif;
    background-color: #f4f4f4;
    margin: 0;
    padding: 0;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

.login-container {
    width: 400px;
}

h1 {
    color: #333;
    text-align: center;
    margin-bottom: 30px;
}

form {
    background-color: white;
    padding: 30px;
    border-radius: 8px;
    box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
}

.form-group {
    margin-bottom: 20px;
}

label {
    display: block;
    margin-bottom: 8px;
    font-weight: bold;
    color: #555;
}

input[type="text"], input[type="password"] {
    width: 100%;
    padding: 12px;
    border: 1px solid #ddd;
    border-radius: 4px;
    box-sizing: border-box;
    font-size: 14px;
    transition: border 0.3s ease;
}

.uname {
    background-color: #f9f9f9;
    border-left: 4px solid #4CAF50;
}

.pass {
    background-color: #f9f9f9;
    border-left: 4px solid #2196F3;
}

input[type="text"]:focus, input[type="password"]:focus {
    outline: none;
    border-color: #4CAF50;
    box-shadow: 0 0 5px rgba(76, 175, 80, 0.3);
}

input[type="submit"] {
    background-color: #4CAF50;
    color: white;
    padding: 14px;
    border: none;
    border-radius: 4px;
    cursor: pointer;
    width: 100%;
    font-size: 16px;
    font-weight: bold;
    letter-spacing: 1px;
    transition: background-color 0.3s;
}

input[type="submit"]:hover {
    background-color: #45a049;
}

@media screen and (max-width: 480px) {
    .login-container {
        width: 90%;
    }
    
    form {
        padding: 20px;
    }
}
	
	</style>

</head>
<body>
	
	<div class="login-container">
        <h1>Login Page</h1>
        
        <form action="LoginServlet" method="post">
            <div class="form-group">
                <label for="username">User Name:</label>
                <input type="text" class="uname" name="uid" placeholder="Enter your username">
            </div>
            
            <div class="form-group">
                <label for="password">Password:</label>
                <input type="password" class="pass" name="pass" placeholder="Enter your password">
            </div>
            
            <div class="form-group">
                <input type="submit" name="submit" value="Login">
            </div>
        </form>
    </div>

</body>
</html>