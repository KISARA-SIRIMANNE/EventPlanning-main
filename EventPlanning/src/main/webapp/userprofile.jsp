<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Event Profile</title>
    <style>
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background-color: #f5f7fa;
            color: #333;
            padding: 20px;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        
        h1 {
            color: #2c3e50;
            text-align: center;
            margin-bottom: 30px;
            font-size: 32px;
            border-bottom: 2px solid #3498db;
            padding-bottom: 10px;
            position: relative;
        }
        
        h1:after {
            content: '';
            position: absolute;
            bottom: -2px;
            left: 0;
            width: 80px;
            height: 2px;
            background-color: #e74c3c;
        }
        
        
        .table-container {
            overflow-x: auto;
            margin-bottom: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 25px rgba(0, 0, 0, 0.1);
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            background-color: white;
            border-radius: 8px;
            overflow: hidden;
        }
        
        th {
            background-color: #34495e;
            color: white;
            padding: 15px;
            text-align: left;
            font-weight: 500;
            text-transform: uppercase;
            font-size: 14px;
            letter-spacing: 0.5px;
        }
        
        td {
            padding: 15px;
            border-bottom: 1px solid #ecf0f1;
            font-size: 14px;
        }
        
        tr:hover {
            background-color: #f8f9fa;
        }
        
        tr:last-child td {
            border-bottom: none;
        }
        
        
        .btn-container {
            display: flex;
            justify-content: space-between;
            gap: 10px;
        }
        
        .btn {
            cursor: pointer;
            padding: 8px 16px;
            border: none;
            border-radius: 4px;
            font-weight: bold;
            transition: all 0.3s ease;
            font-size: 13px;
        }
        
        .btn-update {
            background-color: #3498db;
            color: white;
        }
        
        .btn-update:hover {
            background-color: #2980b9;
        }
        
        .btn-delete {
            background-color: #e74c3c;
            color: white;
        }
        
        .btn-delete:hover {
            background-color: #c0392b;
        }
        
        .btn-create {
            background-color: #2ecc71;
            color: white;
            padding: 12px 20px;
            font-size: 16px;
            display: inline-block;
            text-decoration: none;
            margin-top: 20px;
            border-radius: 6px;
        }
        
        .btn-create:hover {
            background-color: #27ae60;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        
        
        .event-type {
            display: inline-block;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
            color: white;
            text-transform: uppercase;
        }
        
        .type-wedding {
            background-color: #e91e63;
        }
        
        .type-birthday {
            background-color: #9c27b0;
        }
        
        .type-corporate {
            background-color: #3f51b5;
        }
        
        .type-conference {
            background-color: #009688;
        }
        
        .type-other {
            background-color: #607d8b;
        }
        
        
        .create-container {
            text-align: center;
            margin-top: 20px;
        }
        
        
        @media screen and (max-width: 768px) {
            .container {
                padding: 10px;
            }
            
            th, td {
                padding: 8px;
                font-size: 12px;
            }
            
            .btn {
                padding: 6px 10px;
                font-size: 11px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>My Event Profile</h1>
        
        <div class="table-container">
            <table>
                <tr>
                    <th>ID</th>
                    <th>Event Name</th>
                    <th>Type</th>
                    <th>Venue</th>
                    <th>Date</th>
                    <th>Contact</th>
                    <th>Guests</th>
                    <th>Budget</th>
                    <th>Services</th>
                    <th>Description</th>
                    <th>Actions</th>
                </tr>
                
                <c:forEach var="event" items="${eventDetails}">
                <tr>
                    <td>${event.id}</td>
                    <td><strong>${event.name}</strong></td>
                    
                    <td> ${event.type}</td>
                    
                    <td>${event.venue}</td>
                    <td>${event.date}</td>
                    <td>${event.contactNumber}</td>
                    <td>${event.guestCount}</td>
                    <td>${event.budget}</td>
                    <td>${event.requiredServices}</td>
                    <td>${event.description}</td>
                    <td>
                        <div class="btn-container">
                            <a href="updateevent.jsp?id=${event.id}&name=${event.name}&type=${event.type}&venue=${event.venue}&date=${event.date}&contactNumber=${event.contactNumber}&guestCount=${event.guestCount}&budget=${event.budget}&requiredServices=${event.requiredServices}&description=${event.description}">
                                <button class="btn btn-update">Update</button>
                            </a>
                            
                            <form action="DeleteEventServlet" method="post">
                                <input type="hidden" name="id" value="${event.id}"/>
                                <button class="btn btn-delete">Delete</button>
                            </form>
                        </div>
                    </td>
                </tr>
                </c:forEach>
            </table>
        </div>
        
        <div class="create-container">
            <a href="insertevent.jsp" class="btn btn-create">
                Create New Event Request
            </a>
        </div>
    </div>
</body>
</html>