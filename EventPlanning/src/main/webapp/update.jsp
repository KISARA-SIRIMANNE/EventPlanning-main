<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Form</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet" href="css/darkmode.css">
	<script src="js/darkmode.js" defer></script>
    
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', sans-serif;
            background: #f0ece3;
            color: #0d1b2a;
        }

        .header {
            background: #3E2723;
            padding: 25px;
            text-align: center;
            font-size: 30px;
            font-weight: 700;
            letter-spacing: 1px;
            color: #fff;
            border-bottom: 2px solid #d4af37;
        }

        .form-container {
            max-width: 600px;
            background: linear-gradient(135deg, #fff7ed, #e4d3ba);
            margin: 50px auto;
            padding: 25px 40px;
            border-radius: 20px;
            box-shadow: 0 8px 24px rgba(0,0,0,0.2);
            width: 450px;
        }

        h2 {
            text-align: center;
            color: #4E342E;
            margin-bottom: 30px;
        }

        .form-group {
            margin-bottom: 20px;
        }
        
        .form-group.role{
        	width: 95%;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #3E2723;
        }

        input {
            width: 95%;
            padding: 10px;
            border: 1px solid #BCAAA4;
            border-radius: 5px;
            font-size: 14px;
            transition: border-color 0.3s;
        }

        input:focus {
            border-color: #d4af37;
            outline: none;
        }

        .validation-msg {
            font-size: 0.85em;
            color: red;
            margin-top: 4px;
        }

        input.valid {
            border-color: green;
        }

        input.invalid {
            border-color: red;
            animation: shake 0.3s;
        }

        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            25% { transform: translateX(-4px); }
            50% { transform: translateX(4px); }
            75% { transform: translateX(-4px); }
        }

        .buttons {
            display: flex;
            justify-content: space-between;
            margin-top: 25px;
        }

        button {
        	align-items: right;
            background-color: #3E2723;
            color: #fff;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            margin-right: 20px;
            font-size: 15px;
            cursor: pointer;
            transition: all 0.3s ease-in-out;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
        }

        button:hover {
            background-color: #f7c04a;
            color: #1B1B1B;
            transform: scale(1.03);
        }
        
        select {
		    width: 100%;
		    padding: 10px;
		    border: 1px solid #BCAAA4;
		    border-radius: 5px;
		    font-size: 14px;
		    background-color: #fff;
		    transition: border-color 0.3s;
		}
		
		select:focus {
		    border-color: #d4af37;
		    outline: none;
		}
        
    </style>
</head>
<body>

    <%
        String id = request.getParameter("id");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String contact_number = request.getParameter("contact_number");
        String role = request.getParameter("role");
        String password = request.getParameter("password");
    %>
<div class="form-container">
    <h2>Update Staff Details</h2>
    <form action="updateServelet" method="post" novalidate onsubmit="return validateForm(event)">
        
        <div class="form-group">
            <label for="id">ID:</label>
            <input type="text" id="id" name="id" value="<%=id %>" readonly>
        </div>
        
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<%=name %>" required pattern="[A-Za-z ]{2,}" title="Only letters, at least 2 characters">
            <div class="validation-msg" id="name-msg"></div>
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<%=email %>" required title="Enter a valid email">
            <div class="validation-msg" id="email-msg"></div>
        </div>
        
        <div class="form-group">
            <label for="contact_number">Contact:</label>
            <input type="text" id="contact_number" name="contact_number" value="<%=contact_number %>" required pattern="\\d{10}" title="Enter a 10-digit contact number">
            <div class="validation-msg" id="contact-msg"></div>
        </div>
        
        <div class="form-group">
		    <label for="role">Role:</label>
		    <select id="role" name="role" required>
		        
		        <option value="Admin" <%= role.equals("Admin") ? "selected" : "" %>>Admin</option>
		        <option value="Event Planner" <%= role.equals("Event Planner") ? "selected" : "" %>>Event Planner</option>
		        <option value="Service Provider" <%= role.equals("Service Provider") ? "selected" : "" %>>Service Provider</option>
		    </select>
		    <div class="validation-msg" id="role-msg"></div>
		</div>

        
        
        <div class="form-group">
            <label for="password">Password:</label>
            <input type="text" id="password" name="password" value="<%=password %>" required pattern="(?=.*[A-Za-z])(?=.*\\d)[A-Za-z\\d]{6,}" title="Minimum 6 characters, at least one letter and one number">
            <div class="validation-msg" id="password-msg"></div>
        </div>

        <button type="button" onclick="window.location.href='adminDashboard.jsp'">Back to home</button>
        <button type="submit">Submit</button>
    </form>
</div>


    <script>
        const fields = [
            { id: 'name', msgId: 'name-msg', pattern: /^[A-Za-z\s]+$/, title: 'Only letters are allowed' },
            { id: 'email', msgId: 'email-msg', pattern: /^[^@\s]+@[^@\s]+\.[^@\s]+$/, title: 'Enter a valid email address' },
            { id: 'contact_number', msgId: 'contact-msg', pattern: /^0\d{9}$/, title: 'Must be 10 digits and start with a 0' },
            { id: 'role', msgId: 'role-msg', pattern: null, title: '' },
            { id: 'password', msgId: 'password-msg', pattern: /^(?=.*\d).{5,}$/, title: 'At least 5 characters and one number required' }
        ];

        fields.forEach(field => {
            const input = document.getElementById(field.id);
            const msg = document.getElementById(field.msgId);

            input.addEventListener('input', () => {
                const value = input.value.trim();

                // Skip validation for "role"
                if (!field.pattern) {
                    input.classList.remove('invalid');
                    input.classList.add('valid');
                    msg.textContent = '';
                    return;
                }

                if (field.pattern.test(value)) {
                    input.classList.remove('invalid');
                    input.classList.add('valid');
                    msg.textContent = '';
                } else {
                    input.classList.remove('valid');
                    input.classList.add('invalid');
                    msg.textContent = field.title;
                }
            });
        });

        function validateForm(event) {
            let allValid = true;

            fields.forEach(field => {
                const input = document.getElementById(field.id);
                const msg = document.getElementById(field.msgId);
                const value = input.value.trim();

                if (field.pattern && !field.pattern.test(value)) {
                    input.classList.add('invalid');
                    msg.textContent = field.title;
                    allValid = false;
                }
            });

            if (!allValid) {
                alert("⚠️ Please correct the highlighted fields.");
                event.preventDefault();
                return false;
            }

            return true;
        }
    </script>


</body>
</html>
