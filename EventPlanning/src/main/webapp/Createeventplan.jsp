<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Create Event Plan</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 20px;
        }
        .form-container {
            max-width: 600px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
        }
        h1 {
            color: #4a4a4a;
            text-align: center;
            margin-bottom: 30px;
        }
        .form-group {
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #555;
        }
        input[type="text"], 
        textarea,
        select {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 16px;
            box-sizing: border-box;
        }
        textarea {
            height: 100px;
            resize: vertical;
        }
        select {
            appearance: none;
            background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6 9 12 15 18 9'%3e%3c/polyline%3e%3c/svg%3e");
            background-repeat: no-repeat;
            background-position: right 10px center;
            background-size: 1em;
        }
        .button-group {
            display: flex;
            justify-content: space-between;
            margin-top: 30px;
        }
        .btn {
            padding: 12px 24px;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        .btn-submit {
            background-color: #4CAF50;
            color: white;
        }
        .btn-submit:hover {
            background-color: #45a049;
        }
        .btn-cancel {
            background-color: #f44336;
            color: white;
        }
        .btn-cancel:hover {
            background-color: #d32f2f;
        }
    </style>
</head>
<body>
    <div class="form-container">
        <h1>Create Event Plan</h1>
        <form action="Createeventplanservlet" method="post" id="create-event-form">
			
			<input type="hidden" name="requestid" value="${param.requestid}">
            
            <div class="form-group">
                <label for="title">Event Title:</label>
                <input type="text" id="title" name="title" required>
                <span id="title-text" style="font-size: 12px; color: red;"></span>
            </div>
            
            <div class="form-group">
			    <label>Assigned Provider:</label>
			    <div class="checkbox-group" required>
				    <input type="checkbox" name="assignedProvider" value="sumudu catering co.">sumudu catering co.
				        
				    <input type="checkbox" name="assignedProvider" value="Jehan Manpower">Jehan Manpower
				        
				    <input type="checkbox" name="assignedProvider" value="Wethmin Catering co.">Wethmin Catering co.
				        
				    <input type="checkbox" name="assignedProvider" value="Megha Venues">Megha Venues
				        
					<input type="checkbox" name="assignedProvider" value="Liyoni decor co.">Liyoni decor co.
					
					<input type="checkbox" name="assignedProvider" value="Navindu electronics co.">Navindu electronics co.
				</div>
			</div>
            
            <div class="form-group">
                <label for="progress">Progress:</label>
                <select id="progress" name="progress" required>
                    <option value="">-- Select Progress --</option>
                    <option value="Just started">Just started</option>
                    <option value="10%">10%</option>
                    <option value="25%">25%</option>
                    <option value="50%">50%</option>
                    <option value="75%">75%</option>
                    <option value="90%">90%</option>
                    <option value="100%">100%</option>
                </select>
            </div>
            
            <div class="form-group">
                <label for="confirmedLocation">Confirmed Location:</label>
                <input type="text" id="confirmedLocation" name="confirmedLocation" required>
            </div>
            
            <div class="form-group">
                <label for="paymentStatus">Payment Status:</label>
                <select id="paymentStatus" name="paymentStatus" required>
                    <option value="">-- Select Status --</option>
                    <option value="partial">Partial</option>
                    <option value="not_paid">Not Paid</option>
                    <option value="paid_in_full">Paid in Full</option>
                </select>
            </div>
            
            <div class="form-group">
                <label for="plannerNotes">Planner Notes:</label>
                <textarea id="plannerNotes" name="plannerNotes"></textarea>
                <span id="plannerNotes-text" style="font-size: 12px; color: red;"></span>
            </div>
            
            <div class="button-group">
                <button type="button" class="btn btn-cancel" onclick="window.location.href='dashboard.jsp'">Cancel</button>
                <button type="submit" class="btn btn-submit">Save Plan</button>
            </div>
        </form>
    </div>
    
    <!--Validate title name if any numbers are there-->
    <script>
		const titleInput = document.getElementById('title');
	    titleInput.addEventListener('blur', function() {
	        const inputValue = this.value;
	        
	        if (/\d/.test(inputValue)) {
	        	document.getElementById("title-text").textContent = "Should not contain numbers!";
	            
	   
	        } else {
	        	document.getElementById("title-text").textContent = "";
	        }
	    });
    </script>
    
    <!--Validate title name if any numbers are there-->
    <script>
	    const textarea = document.getElementById("plannerNotes");
	    textarea.addEventListener('blur', function() {
	    	
	    	if(textarea.value.length > 300){
		    	document.getElementById("plannerNotes-text").textContent = "Maxximum characters are 300!";
	     
	            
	       /*      document.getElementById("create-event-form").addEventListener("submit", function(event) {
	                event.preventDefault();
	            }); */
	            
		    }else{
		    	document.getElementById("plannerNotes-text").textContent = "";
		    }
	    });
	    
    </script>
    
    <c:if test="${param.createsuccess == true}">
    	<script>
			alert('Creating Event Plan Success!');
			window.location.href = "PlannerdashboardServlet";
		</script>
    </c:if>
</body>
</html>