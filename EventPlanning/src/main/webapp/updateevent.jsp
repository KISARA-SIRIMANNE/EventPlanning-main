<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Update Event</title>
  <style>
   
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: Arial, sans-serif;
    }
 
 
    body {
      background-color: #f8f9fe;
      color: #333;
      line-height: 1.5;
      padding: 15px;
    }
    
    
    .container {
      max-width: 800px;
      margin: 30px auto;
      background-color: white;
      border-radius: 5px;
      box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
      padding: 30px;
    }
    
   
    .header {
      text-align: center;
      margin-bottom: 30px;
    }
    
    .header h1 {
      color: #333;
      font-size: 28px;
      margin-bottom: 10px;
    }
    
    .header p {
      color: #666;
      font-size: 16px;
    }
    
    
    .form-group {
      margin-bottom: 20px;
    }
    
    label {
      display: block;
      margin-bottom: 8px;
      font-weight: bold;
      font-size: 14px;
      color: #444;
    }
    
    input, textarea, select {
      width: 100%;
      padding: 10px;
      border: 1px solid #ddd;
      border-radius: 4px;
      font-size: 16px;
    }
    
    input:focus, textarea:focus, select:focus {
      outline: none;
      border-color: #666;
    }
    
    textarea {
      resize: vertical;
      min-height: 100px;
    }
    
    
    .form-row {
      display: flex;
      gap: 15px;
      flex-wrap: wrap;
    }
    
    .form-row .form-group {
      flex: 1 1 calc(50% - 8px);
      min-width: 200px;
    }
    
   
    .button-group {
      display: flex;
      justify-content: space-between;
      margin-top: 30px;
    }
    
    .btn {
      padding: 10px 20px;
      border-radius: 4px;
      font-weight: bold;
      font-size: 16px;
      border: none;
      cursor: pointer;
    }
    
    .btn-primary {
      background-color: #333;
      color: white;
    }
    
    .btn-primary:hover {
      background-color: #555;
    }
    
    .btn-secondary {
      background-color: white;
      color: #333;
      border: 1px solid #ddd;
    }
    
    .btn-secondary:hover {
      background-color: #f5f5f5;
    }
    
   
    input[readonly] {
      background-color: #f5f5f5;
      cursor: not-allowed;
    }
    
    
    .select-wrapper {
      position: relative;
    }
    
    .select-wrapper::after {
      content: '';
      position: absolute;
      right: 12px;
      top: 50%;
      transform: translateY(-50%);
      width: 0;
      height: 0;
      border-left: 6px solid transparent;
      border-right: 6px solid transparent;
      border-top: 6px solid #444;
      pointer-events: none;
    }
  </style>
</head>
<body>
  <div class="container">
    <div class="header">
      <h1>Update Event</h1>
      <p>Update your event details below</p>
    </div>
    
    <%
    
    String id = request.getParameter("id");
    String name = request.getParameter("name");
    String type = request.getParameter("type");
    String venue = request.getParameter("venue");
    String date = request.getParameter("date");
    String contactNumber = request.getParameter("contactNumber");
    String guestCount = request.getParameter("guestCount");
    String budget = request.getParameter("budget");
    String requiredServices = request.getParameter("requiredServices");
    String description = request.getParameter("description");
    
    
    %>
    
    <form action="UpdateEventServlet" method="post" id="eventForm">
      <div class="form-row">
        <div class="form-group">
          <label for="id">ID</label>
          <input type="text" id="id" name="id" value="<%=id%>" readonly>
        </div>
        
        <div class="form-group">
          <label for="name">Event Name</label>
          <input type="text" id="name" name="name" value="<%=name%>" required>
        </div>
      </div>
      
      <div class="form-row">
        <div class="form-group">
        
          <label for="type">Event Type</label>
          
          <div class="select-wrapper">
            <select id="type" name="type" required>
              <option value="Wedding" <%= type.equals("Wedding") ? "selected" : "" %>>Wedding</option>
              <option value="Corporate" <%= type.equals("Corporate") ? "selected" : "" %>>Corporate Event</option>
              <option value="Birthday" <%= type.equals("Birthday") ? "selected" : "" %>>Birthday Party</option>
              <option value="Anniversary" <%= type.equals("Anniversary") ? "selected" : "" %>>Anniversary</option>
              <option value="Other" <%= type.equals("Other") ? "selected" : "" %>>Other</option>
            </select>
            
          </div>
        </div>
        
        <div class="form-group">
          <label for="venue">Venue</label>
          <input type="text" id="venue" name="venue" value="<%=venue%>" required>
        </div>
      </div>
      
      <div class="form-row">
        <div class="form-group">
          <label for="date">Event Date</label>
          <input type="date" id="date" name="date" value="<%=date%>" required>
        </div>
        
        <div class="form-group">
          <label for="contactNumber">Contact Number</label>
          <input type="tel" id="contactNumber" name="contactNumber" value="<%=contactNumber%>" required>
        </div>
      </div>
      
      <div class="form-row">
        <div class="form-group">
          <label for="guestCount">Expected Number of Guests</label>
          <input type="number" id="guestCount" name="guestCount" value="<%=guestCount%>" required min="1">
        </div>
        
        <div class="form-group">
          <label for="budget">Budget</label>
          <input type="number" id="budget" name="budget" value="<%=budget%>" required min="0">
        </div>
      </div>
      
      <div class="form-group">
        <label for="requiredServices">Required Services</label>
        <div class="select-wrapper">
        
          <select id="requiredServices" name="requiredServices" required>
          
            <option value="Manpower" <%= requiredServices.equals("Manpower") ? "selected" : "" %>>Man power</option>
            <option value="Catering" <%= requiredServices.equals("Catering") ? "selected" : "" %>>Catering</option>
            <option value="Decoration" <%= requiredServices.equals("Decoration") ? "selected" : "" %>>Decoration</option>
            <option value="Photography" <%= requiredServices.equals("Photography") ? "selected" : "" %>>Photography</option>
            <option value="electronics" <%= requiredServices.equals("electronics") ? "selected" : "" %>>Electronics</option>
            
          </select>
          
        </div>
      </div>
      
      <div class="form-group">
        <label for="description">Event Description</label>
        <textarea id="description" name="description" required><%=description%></textarea>
      </div>
      
      <div class="button-group">
        <a href="EventAll">
          <button type="button" class="btn btn-secondary">Cancel</button>
        </a>
        <button type="submit" class="btn btn-primary">Update Event</button>
      </div>
    </form>
  </div>
  
   
  <script>
  


  document.addEventListener('DOMContentLoaded', function() {
    
    
    
    const form = document.getElementById('eventForm');
    const contactNumber = document.getElementById('contactNumber');
    const venue = document.getElementById('venue');
    const guestCount = document.getElementById('guestCount');
    const budget = document.getElementById('budget');
    const requiredServices = document.getElementById('requiredServices');
    
    
    
    
    contactNumber.addEventListener('blur', function() {
      
      if (contactNumber.value.trim() === '') {
        
        showError(contactNumber, 'Contact number is required');
      } else if (!/^\d{10}$/.test(contactNumber.value.replace(/\D/g, ''))) {
        
        showError(contactNumber, 'Please enter a valid 10-digit phone number');
      } else {
        
        clearError(contactNumber);
      }
    });
    
   
    venue.addEventListener('blur', function() {
    
      if (venue.value.trim() === '') {
        
        showError(venue, 'Venue is required');
      } else {
        
        clearError(venue);
      }
    });
    
    
    guestCount.addEventListener('blur', function() {
      
      if (guestCount.value === '') {
       
        showError(guestCount, 'Number of guests is required');
      } else if (parseInt(guestCount.value) <= 0) {
        
        showError(guestCount, 'Number of guests must be greater than 0');
      } else {
        
        clearError(guestCount);
      }
    });
    
    
    budget.addEventListener('blur', function() {
      
      if (budget.value === '') {
       
        showError(budget, 'Budget is required');
      } else if (parseInt(budget.value) <= 0) {
        
        showError(budget, 'Budget must be greater than 0');
      } else {
       
        clearError(budget);
      }
    });
    
    
    requiredServices.addEventListener('change', function() {
     
      if (requiredServices.value === '') {
       
        showError(requiredServices, 'Please select required services');
      } else {
        
        clearError(requiredServices);
      }
    });
    
    
    form.addEventListener('submit', function(event) {
      
      let hasErrors = false;
      
     
      if (contactNumber.value.trim() === '') {
        showError(contactNumber, 'Contact number is required');
        hasErrors = true;
      } else if (!/^\d{10}$/.test(contactNumber.value.replace(/\D/g, ''))) {
        showError(contactNumber, 'Please enter a valid 10-digit phone number');
        hasErrors = true;
      }
      
     
      if (venue.value.trim() === '') {
        showError(venue, 'Venue is required');
        hasErrors = true;
      }
      
      
      if (guestCount.value === '') {
        showError(guestCount, 'Number of guests is required');
        hasErrors = true;
      } else if (parseInt(guestCount.value) <= 0) {
        showError(guestCount, 'Number of guests must be greater than 0');
        hasErrors = true;
      }
      
      
      if (budget.value === '') {
        showError(budget, 'Budget is required');
        hasErrors = true;
      } else if (parseInt(budget.value) <= 0) {
        showError(budget, 'Budget must be greater than 0');
        hasErrors = true;
      }
      
      
      if (requiredServices.value === '') {
        showError(requiredServices, 'Please select required services');
        hasErrors = true;
      }
      
      
      if (hasErrors) {
        event.preventDefault();
      }
    });
    
   
     function showError(inputElement, message) {
      
      clearError(inputElement);
      
      
      const errorElement = document.createElement('div');
      errorElement.className = 'error-message';
      errorElement.style.color = 'red';
      errorElement.style.fontSize = '12px';
      errorElement.style.marginTop = '5px';
      errorElement.textContent = message;
      
     
      inputElement.parentElement.appendChild(errorElement);
      
      
      inputElement.style.borderColor = 'red';
    }
    
    
    function clearError(inputElement) {
      
      const existingError = inputElement.parentElement.querySelector('.error-message');
      
     
      if (existingError) {
        existingError.remove();
      }
      
      
      inputElement.style.borderColor = '#ddd';
    }
  }); 
  

  </script>
  
</body>
</html>