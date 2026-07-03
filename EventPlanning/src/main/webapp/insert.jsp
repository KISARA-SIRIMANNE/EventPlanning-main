<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Staff Allocation</title>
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
            border-radius: 20px;
            margin: 50px auto;
            padding: 30px 40px;
            width: 450px;
            box-shadow: 0 8px 24px rgba(0,0,0,0.2);
        }

        h2 {
            text-align: center;
            color: #4E342E;
            margin-bottom: 30px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #5e453a;
        }

        input {
            width: 100%;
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
            background-color: #3E2723;
            color: #fff;
            padding: 10px 18px;
            border: none;
            border-radius: 5px;
            font-weight: bold;
            font-size: 15px;
            cursor: pointer;
            transition: background-color 0.3s ease, transform 0.2s ease;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
        }

        button:hover {
            background-color: #f7c04a;
            color: #1B1B1B;
            transform: scale(1.03);
        }
        
        select {
		    width: 104%;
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
    <div class="header">CREATE NEW STAFF</div>

    <div class="form-container">
    
        <h2>Staff Registration Form</h2>

        <form action="insertServelet" method="post" novalidate onsubmit="return validateForm(event)">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" required pattern="[A-Za-z ]{2,}" title="Only letters, at least 2 characters">
                <div class="validation-msg" id="name-msg"></div>
            </div>

            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required title="Enter a valid email">
                <div class="validation-msg" id="email-msg"></div>
            </div>

            <div class="form-group">
                <label for="contact_number">Contact Number:</label>
                <input type="text" id="contact_number" name="contact_number" required pattern="0\\d{9}" title="Must be 10 digits and start with 0">
                <div class="validation-msg" id="contact-msg"></div>
            </div>

            <div class="form-group">
			    <label for="role">Role:</label>
			    <select id="role" name="role" required>
			        <option value="">Select a role</option>
			        <option value="Admin">Admin</option>
			        <option value="Event Planner">Event Planner</option>
			        <option value="Service Provider">Service Provider</option>
			    </select>
			    <div class="validation-msg" id="role-msg"></div>
			</div>


            <div class="form-group">
                <label for="password">Password:</label>
                <input type="password" id="password" name="password" required pattern="(?=.*[A-Za-z])(?=.*\\d)[A-Za-z\\d]{6,}" title="Minimum 6 characters, at least one letter and one number">
                <div class="validation-msg" id="password-msg"></div>
            </div>

            <div class="buttons">
                <button type="button" onclick="window.location.href='adminDashboard.jsp'"><i class="fas fa-arrow-left"></i> Home</button>
                <button type="submit"><i class="fas fa-paper-plane"></i> Submit</button>
            </div>
        </form>
    </div>

    <script>
        const fields = [
            { id: 'name', msgId: 'name-msg', pattern: /^[A-Za-z\s]{2,}$/, title: 'Only letters, at least 2 characters' },
            { id: 'email', msgId: 'email-msg', pattern: /^[^@\s]+@[^@\s]+\.[^@\s]+$/, title: 'Enter a valid email address' },
            { id: 'contact_number', msgId: 'contact-msg', pattern: /^0\d{9}$/, title: 'Must be 10 digits and start with a 0' },
            { id: 'role', msgId: 'role-msg', pattern: /^[A-Za-z\s]+$/, title: 'Only letters allowed' },
            { id: 'password', msgId: 'password-msg', pattern: /^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{6,}$/, title: 'At least 6 characters, one letter and one number' }
        ];

        fields.forEach(field => {
            const input = document.getElementById(field.id);
            const msg = document.getElementById(field.msgId);

            input.addEventListener('input', () => {
                const value = input.value.trim();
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
                if (!field.pattern.test(input.value.trim())) {
                    input.classList.add('invalid');
                    allValid = false;
                }
            });
            return allValid;
        }
    </script>
</body>
</html>
