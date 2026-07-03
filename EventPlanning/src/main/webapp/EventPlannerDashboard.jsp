<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
    <title>The Event Bliss</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        /* Header Styles */
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 30px;
            background: purple;
            color: white;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            position: relative;
        }
        
        .logo {
            font-size: 28px;
            font-weight: 700;
            text-decoration: none;
            color: white;
        }
        
        .nav-links {
            display: flex;
            gap: 25px;
            align-items: center;
        }
        
        .nav-links a {
            color: white;
            text-decoration: none;
            font-size: 16px;
            font-weight: 500;
            transition: all 0.3s ease;
            padding: 5px 0;
            border-bottom: 2px solid transparent;
        }
        
        .nav-links a:hover {
            border-bottom: 2px solid white;
        }
        
        .auth-buttons {
            display: flex;
            gap: 15px;
            margin-left: 30px;
        }
        
        .btn {
            padding: 8px 20px;
            border-radius: 25px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            border: none;
            font-size: 14px;
        }
        
        .btn-login {
            background-color: transparent;
            color: white;
            border: 2px solid white;
        }
        
        .btn-login:hover {
            background-color: rgba(255,255,255,0.1);
        }
        
        .btn-signup {
            background-color: white;
            color: #6e48aa;
        }
        
        .btn-signup:hover {
            background-color: #f0f0f0;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        
        /* Mobile Menu Styles */
        .menu-toggle {
            display: none;
            cursor: pointer;
            z-index: 1001;
        }
  /*       
        .hamburger {
            width: 30px;
            height: 3px;
            background: white;
            position: relative;
            transition: all 0.3s ease;
        }
        
        .hamburger:before,
        .hamburger:after {
            content: '';
            position: absolute;
            width: 20px;
            height: 3px;
            background: white;
            transition: all 0.3s ease;
            margin-right: 20px;
        } */
        
    /*     .hamburger:before {
            top: -5px;
        }
        
        .hamburger:after {
            top: 5px;
        } */
        
        .profile{
        	disply: flex;
        	flex-direction: row;
        	align-items: center;
        	justify-content:space-between;
        	gap: 10px;
        	height: 50px;
        	width: auto;
        }
        
        .profile .p{
        	display: block;
        	font-size: 10px;
        }
        
        
        
       /*  /* Mobile Responsive Styles */
        /* @media (max-width: 992px) {
            .nav-links {
                position: fixed;
                top: 0;
                right: -100%;
                width: 70%;
                height: 100vh;
                background: purple;
                flex-direction: column;
                justify-content: center;
                align-items: center;
                gap: 30px;
                transition: all 0.5s ease;
                z-index: 1000;
                padding-top: 80px;
                box-shadow: -5px 0 15px rgba(0,0,0,0.2);
            }
            
           	.pc-profile{
           		display: none;
           	}
            
            .nav-links.active {
                right: 0;
            }
            
            .auth-buttons {
                flex-direction: column;
                margin-left: 0;
                width: 80%;
                align-items: center;
            }
            
            .menu-toggle, .mobile-profile {
                display: block;
            }
            
            .menu-toggle.active .hamburger {
                background: transparent;
            }
            
            .menu-toggle.active .hamburger:before {
                transform: rotate(45deg);
                top: 0;
            }
            
            .menu-toggle.active .hamburger:after {
                transform: rotate(-45deg);
                top: 0;
            }
        }  */
        
       
        
        
        body{
        	padding: 0px;
        	margin: 0px;
        }
        
        table{
        	border: none;
        	position: relative;
        	justify-content: center;
        	align-items: center;
        }
        table th{
        	font-weight: bold;
        }
        
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f2f4f7;
        }

        .table-container {
            margin: auto;
            background: #ffffff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        .table-container h1 {
            color: #333;
            margin-bottom: 20px;
            text-align: center;
            font-size: 24px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 40px;
        }

        th, td {
            padding: 12px 15px;
            text-align: left;
            border-bottom: 1px solid #ddd;
            font-size: 14px;
        }

        th {
            background-color: #f0f0f0;
            color: #444;
        }

        tr:hover {
            background-color: #f9f9f9;
        }

        .btn-create-event, .btn-delete-event {
            padding: 6px 12px;
            border: none;
            border-radius: 5px;
            font-size: 13px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .btn-create-event {
            background-color: #4CAF50;
            color: white;
        }

        .btn-create-event:hover {
            background-color: #45a049;
        }

        .btn-delete-event {
            background-color: #e74c3c;
            color: white;
        }

        .btn-delete-event:hover {
            background-color: #c0392b;
        }

        a {
            text-decoration: none;
        }
    </style>
</head>
<body>
    <header class="header">
        <a href="index.jsp" class="logo">The Event Bliss</a>
        
 <!--        <div class="menu-toggle" id="mobile-menu">
            <span class="hamburger"></span>
        </div> -->
        
        <div class="nav-links" id="nav-links">
            <a href="about.jsp">About Us</a>
            <a href="services.jsp">Services</a>
            <a href="contact.jsp">Contact Us</a>
        </div>
        
        <div class="profile pc-profile">
           		<p>Hello, ${sessionScope.username} </p>
           		
        </div>
        
        <a href="EventPlannerLogoutServlet" style="padding: 10px;background-color: white; border-radius: 10px; color: purple;">Log Out</a>
        
        <!-- <script>
        	document.getElementById('mobile-menu').addEventListener('click', function() {
            	this.classList.toggle('active');
            	document.getElementById('nav-links').classList.toggle('active');
        	});
    	</script> -->
       
    </header>
    
   	<div class="table-container">
	    <h1>Event Requests</h1>
	    <table>
	    	<tr>
	    		<th>ID</th>
	    		<th>Name</th>
	    		<th>Type</th>
	    		<th>Venue</th>
	    		<th>Date</th>
	    		<th>Contact Number</th>
	    		<th>Guest count</th>
	    		<th>Budget</th>
	    		<th>Required services</th>
	    		<th>Description</th>
	    	</tr>
	    	
	    	<c:forEach var="item" items="${eventrequests}">
			    <tr>
			    	<td>${item.getRequestId()}</td>
			    	<td>${item.getName()}</td>
			    	<td>${item.getType()}</td>
			    	<td>${item.getVenue()}</td>
			    	<td>${item.getDate()}</td>
			    	<td>${item.getContactNumber()}</td>
			    	<td>${item.getGuestCount()}</td>
			    	<td>${item.getBudget()}</td>
			    	<td>${item.getRequiredServices()}</td>
			    	<td>${item.getDescription()}</td>
			    	<td>
			    		<a href="Createeventplan.jsp?requestid=${item.getRequestId()}"><button class="btn-create-event">Create Event</button></a>
			    	</td>
			    </tr>
			</c:forEach>	
	    </table>
	    
	    <h1>My Event Plans</h1>
	    <table>
	    	<tr>
	    		<th>Plan ID</th>
	    		<th>Title</th>
	    		<th>Assigned Providers</th>
	    		<th>Progress</th>
	    		<th>Confirmed Location</th>
	    		<th>Payment Status</th>
	    		<th>Planner Notes</th>
	    	</tr>
	    	   
	    	<c:forEach var="item" items="${eventplans}">
			    <tr>
			    	<td>${item.getPlanid()}</td>
			    	<td>${item.getTitle()}</td>
			    	<td>${item.getAssignedProvidersAsString()}</td>
			    	<td>${item.getProgress()}</td>
			    	<td>${item.getConfirmedLocation()}</td>
			    	<td>${item.getPaymentStatus()}</td>
			    	<td>${item.getPlannerNotes()}</td>
			    	<td>
			    		<a href="Updateeventplan.jsp?planid=${item.planid}"><button class="btn-create-event">Update event</button></a>
			    	</td>
			    	<td>
			    		<a href="<c:url value='Deleteventplanservlet?planid=${item.planid}'/>">
			    			<button class="btn-delete-event"> Delete Event</button>  
						</a>
			    	</td>
			    </tr>
			</c:forEach>	
	    </table>
	</div>
</html>