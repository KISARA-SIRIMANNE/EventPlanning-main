<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Event Service Form</title>
<style>
body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background-color: #f1ede8;
        margin: 0;
        padding: 0;
    }

.header {
        background-color: #5a4232;
        color: white;
        padding: 20px;
        text-align: center;
        font-size: 26px;
        font-weight: bold;
        letter-spacing: 1px;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.2);
    }

.form-container {
	max-width: 600px;
	background: linear-gradient(135deg, #fff7ed, #e4d3ba);
	border-radius: 20px;
	margin: 50px auto;
	padding: 125px 50px;
	width: 450px;
	box-shadow: 0 8px 24px rgba(0, 0, 0, 0.2);
}

h2 {
	text-align: center;
	margin-bottom: 30px;
	color: #4E342E;
}

label {
	display: block;
	margin-bottom: 6px;
	font-weight: bold;
	color: #5e453a;
}

input[type="text"], select, input[type="submit"] {
	width: 100%;
	padding: 10px;
	border: 1px solid #ccc;
	border-radius: 5px;
	box-sizing: border-box;
	font-size: 14px;
	margin-bottom: 5px;
}

input[type="submit"] {
	background-color: #5a4232;
	color: white;
	border: none;
	cursor: pointer;
	transition: background-color 0.3s ease;
	margin-top: 10px;
}

input[type="submit"]:hover {
	background-color: #3e2d23;
}

.error-message {
	color: red;
	font-size: 13px;
	margin-bottom: 10px;
	display: none;
}
</style>

<script>
function validateField(inputId, errorId, pattern, errorMessage) {
    const input = document.getElementById(inputId);
    const error = document.getElementById(errorId);

    input.addEventListener("input", () => {
        if (!pattern.test(input.value)) {
            error.textContent = errorMessage;
            error.style.display = "block";
        } else {
            error.style.display = "none";
        }
    });
}

function validateForm(event) {
    const eventid = document.getElementById("eventid");
    const servicetype = document.getElementById("servicetype");
    const budgetrange = document.getElementById("budgetrange");
    const validEventId = /^[0-9]+$/.test(eventid.value);
    const validService = /^[a-zA-Z\s]{2,}$/.test(servicetype.value);
    const validBudget = /^[a-zA-Z0-9\s-]{2,}$/.test(budgetrange.value);

    let valid = true;

    if (!validEventId) {
        document.getElementById("eventid-error").textContent = "Event ID must be numeric.";
        document.getElementById("eventid-error").style.display = "block";
        valid = false;
    }

    if (!validService) {
        document.getElementById("servicetype-error").textContent = "Service Type must be at least 2 letters.";
        document.getElementById("servicetype-error").style.display = "block";
        valid = false;
    }

    if (!validBudget) {
        document.getElementById("budgetrange-error").textContent = "Enter a valid Budget Range.";
        document.getElementById("budgetrange-error").style.display = "block";
        valid = false;
    }

    if (!valid) event.preventDefault();
}

window.onload = () => {
    validateField("eventid", "eventid-error", /^[0-9]+$/, "Event ID must be numeric.");
    validateField("servicetype", "servicetype-error", /^[a-zA-Z\s]{2,}$/, "Service Type must be at least 2 letters.");
    validateField("budgetrange", "budgetrange-error", /^[a-zA-Z0-9\s-]{2,}$/, "Enter a valid Budget Range.");

    document.getElementById("serviceForm").addEventListener("submit", validateForm);
};
</script>

</head>
<body>

	<div class="header">
    Insert Service
	</div>

	<div class="form-container">
		<h2>Event Service Form</h2>
		<form id="serviceForm" action="INSERTSERVLET" method="post">
			<label for="eventid">Event ID:</label>
			<input type="text" id="eventid" name="eventid" required>
			<div id="eventid-error" class="error-message"></div>

			<label for="servicetype">Service Type:</label>
			<select id="servicetype" name="servicetype" required>
				<option value="">-- Select Service Type --</option>
				<option value="Catering">Catering</option>
				<option value="DJ">DJ</option>
				<option value="Decorations">Decorations</option>
				<option value="Photography">Photography</option>
				<option value="Logistics">Logistics</option>
			</select>
			<div id="servicetype-error" class="error-message"></div>
			
			

			<label for="region">Region:</label>
			<select id="region" name="region" required>
				<option value="">-- Select Region --</option>
				<optgroup label="Northern Province">
					<option>Jaffna</option>
					<option>Kilinochchi</option>
					<option>Mannar</option>
					<option>Mullaitivu</option>
					<option>Vavuniya</option>
				</optgroup>
				<optgroup label="North Western Province">
					<option>Puttalam</option>
					<option>Kurunegala</option>
				</optgroup>
				<optgroup label="Western Province">
					<option>Gampaha</option>
					<option>Colombo</option>
					<option>Kalutara</option>
				</optgroup>
				<optgroup label="North Central Province">
					<option>Anuradhapura</option>
					<option>Polonnaruwa</option>
				</optgroup>
				<optgroup label="Central Province">
					<option>Matale</option>
					<option>Kandy</option>
					<option>Nuwara Eliya</option>
				</optgroup>
				<optgroup label="Sabaragamuwa Province">
					<option>Kegalle</option>
					<option>Ratnapura</option>
				</optgroup>
				<optgroup label="Eastern Province">
					<option>Trincomalee</option>
					<option>Batticaloa</option>
					<option>Ampara</option>
				</optgroup>
				<optgroup label="Uva Province">
					<option>Badulla</option>
					<option>Monaragala</option>
				</optgroup>
				<optgroup label="Southern Province">
					<option>Hambantota</option>
					<option>Galle</option>
				</optgroup>
			</select>

			<label for="budgetrange">Budget Range:</label>
			<input type="text" id="budgetrange" name="budgetrange" required>
			<div id="budgetrange-error" class="error-message"></div>

			<input type="submit" value="Submit">
		</form>
	</div>
</body>
</html>