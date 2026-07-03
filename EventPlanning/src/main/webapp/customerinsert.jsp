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

    .registration-container {
        width: 450px;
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

    input[type="text"], input[type="email"], input[type="password"] {
        width: 100%;
        padding: 12px;
        border: 1px solid #ddd;
        border-radius: 4px;
        box-sizing: border-box;
        font-size: 14px;
        transition: border 0.3s ease;
    }

    
    .name {
        background-color: #f9f9f9;
        border-left: 4px solid #4CAF50;
    }

    .email {
        background-color: #f9f9f9;
        border-left: 4px solid #2196F3;
    }

    .phone {
        background-color: #f9f9f9;
        border-left: 4px solid #FF9800;
    }

    .uid {
        background-color: #f9f9f9;
        border-left: 4px solid #9C27B0;
    }

    .psw {
        background-color: #f9f9f9;
        border-left: 4px solid #F44336;
    }

    input[type="text"]:focus, input[type="email"]:focus, input[type="password"]:focus {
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
        .registration-container {
            width: 90%;
        }
        
        form {
            padding: 20px;
        }
    }
</style>


</head>
<body>

	<div class="registration-container">
        <h1>Customer Registration</h1>
        
        <form action="CustomerInsert" method="post">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" class="name" name="name" placeholder="Enter your full name">
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" class="email" name="email" placeholder="Enter your email address">
            </div>
            
            <div class="form-group">
                <label for="phone">Phone Number:</label>
                <input type="text" class="phone" name="phone" placeholder="Enter your phone number">
            </div>
            
            <div class="form-group">
                <label for="uid">User Name:</label>
                <input type="text" class="uid" name="uid" placeholder="Choose a username">
            </div>
            
            <div class="form-group">
                <label for="psw">Password:</label>
                <input type="password" class="psw" name="psw" placeholder="Choose a password">
            </div>
            
            <div class="form-group">
                <input type="submit" name="submit" value="Create Customer">
            </div>
        </form>
    </div>
    
    
    
    
 <script>
    
    const uidInput = document.querySelector('input[name="uid"]');
    const pswInput = document.querySelector('input[name="psw"]');
    const form = document.querySelector('form');
    
    
    const uidError = document.createElement('div');
    uidError.style.color = 'red';
    uidError.style.fontSize = '12px';
    uidInput.parentNode.appendChild(uidError);
    
    const pswError = document.createElement('div');
    pswError.style.color = 'red';
    pswError.style.fontSize = '12px';
    pswInput.parentNode.appendChild(pswError);
    
    
    uidInput.addEventListener('input', function() {
        const username = this.value;
        
        
        if (username.length < 5) {
            uidError.textContent = 'Username must be at least 5 characters';
            this.style.borderColor = 'red';
        } else {
            uidError.textContent = '';
            this.style.borderColor = 'green';
        }
    });
    
    
    pswInput.addEventListener('input', function() {
        const password = this.value;
        const hasSpecialChar = /[!@#$%^&*(),.?":{}|<>]/.test(password);
        
       
        if (password.length < 8) {
            pswError.textContent = 'Password must be at least 8 characters';
            this.style.borderColor = 'red';
        } else if (!hasSpecialChar) {
            pswError.textContent = 'Password must include at least one special character';
            this.style.borderColor = 'red';
        } else {
            pswError.textContent = '';
            this.style.borderColor = 'green';
        }
    });
    
    
    form.addEventListener('submit', function(event) {
        const password = pswInput.value;
        const hasSpecialChar = /[!@#$%^&*(),.?":{}|<>]/.test(password);
        
        if (uidInput.value.length < 5 || password.length < 8 || !hasSpecialChar) {
            event.preventDefault();
            alert('Please fix the errors before submitting');
        }
    });
</script>

    
    

</body>
</html>