<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="Models.Eventplan" %>
<%@ page import="Controller.EventplanDAO" %>
<%@ page import="java.util.Arrays" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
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
    <%
	    int planId = Integer.parseInt(request.getParameter("planid"));
    	EventplanDAO plandao = new EventplanDAO();
	    Eventplan plan = plandao.getById(planId);
    %>
</head>
<body>
    <div class="form-container">
        <h1>Update Event Plan</h1>
        <form action="UpdateEventPlanServlet" method="post">
			
			<input type="hidden" name="planid" value="<%=request.getParameter("planid") %>">
			<input type="hidden" name="requestid" value="<%=plan.getRequestId() %>">
			<input type="hidden" name="employeeId" value="<%=plan.getRequestId() %>">
            
            <div class="form-group">
                <label for="title">Event Title:</label>
                <input type="text" id="title" name="title" required value="<%=plan.getTitle() %>">
            	<span id="title-text" style="font-size: 12px; color: red;"></span>
            </div>
            
            <div class="form-group">
			    <label>Assigned Provider:</label>
			    <div class="checkbox-group" required>
				    <input type="checkbox" name="assignedProvider" value="sumudu catering co." <%= Arrays.asList(plan.getAssignedProviders()).contains("sumudu catering co.") ? "checked" : "" %>>sumudu catering co.
				    
				        
				    <input type="checkbox" name="assignedProvider" value="Jehan Manpower" <%= Arrays.asList(plan.getAssignedProviders()).contains("Jehan Manpower") ? "checked" : "" %>>Jehan Manpower
				    
				        
				    <input type="checkbox" name="assignedProvider" value="Wethmin Catering co." <%= Arrays.asList(plan.getAssignedProviders()).contains("Wethmin Catering co.") ? "checked" : "" %>>Wethmin Catering co.
				    
				        
				    <input type="checkbox" name="assignedProvider" value="Megha Venues" <%= Arrays.asList(plan.getAssignedProviders()).contains("Megha Venues") ? "checked" : "" %>>Megha Venues
				    
				        
					<input type="checkbox" name="assignedProvider" value="Liyoni decor co." <%= Arrays.asList(plan.getAssignedProviders()).contains("Liyoni decor co.") ? "checked" : "" %>>Liyoni decor co.
					
					
					<input type="checkbox" name="assignedProvider" value="Navindu electronics co." <%= Arrays.asList(plan.getAssignedProviders()).contains("Navindu electronics co.") ? "checked" : "" %>>Navindu electronics co.
					
				</div>
			</div>
            
            <div class="form-group">
                <label for="progress">Progress:</label>
                <select id="progress" name="progress" required>
                    <option value="Just started" ${plan.progress == 'Just started' ? 'selected':''}>Just started</option>
                    <option value="10%" ${plan.progress == '10%' ? 'selected':''}>10%</option>
                    <option value="25%" ${plan.progress == '25%' ? 'selected':''}>25%</option>
                    <option value="50%" ${plan.progress == '50%' ? 'selected':''}>50%</option>
                    <option value="75%" ${plan.progress == '75%' ? 'selected':''}>75%</option>
                    <option value="90%" ${plan.progress == '90%' ? 'selected':''}>90%</option>
                    <option value="100%" ${plan.progress == '100%' ? 'selected':''}>100%</option>
                </select>
            </div>
            
            <div class="form-group">
                <label for="confirmedLocation">Confirmed Location:</label>
                <input type="text" id="confirmedLocation" name="confirmedLocation" required value="<%=plan.getConfirmedLocation() %>">
            </div>
            
            <div class="form-group">
                <label for="paymentStatus">Payment Status:</label>
                <select id="paymentStatus" name="paymentStatus" required>
                    <option value="partial" ${plan.paymentStatus == 'partial' ? 'selected':''}>Partial</option>
                    <option value="not_paid" ${plan.paymentStatus == 'not_paid' ? 'selected':''}>Not Paid</option>
                    <option value="paid_in_full" ${plan.paymentStatus == 'paid_in_full' ? 'selected':''}>Paid in Full</option>
                </select>
            </div>
            
            <div class="form-group">
                <label for="plannerNotes">Planner Notes:</label>
                <textarea id="plannerNotes" name="plannerNotes"><%= plan.getPlannerNotes() %></textarea>
            	<span id="plannerNotes-text" style="font-size: 12px; color: red;"></span>
            </div>
            
            <div class="button-group">
                <button type="button" class="btn btn-cancel" onclick="window.location.href='PlannerdashboardServlet'">Cancel</button>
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
	            this.focus();
	        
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
	            this.focus();
	            
		    }else{
		    	document.getElementById("plannerNotes-text").textContent = "";
		    }
	    });
	    
    </script>
    
    <c:if test="${param.updatesuccess == true}">
    	<script>
			alert('Update Event Plan Success!');
			window.location.href = "PlannerdashboardServlet";
		</script>
    </c:if>
</body>
</html>