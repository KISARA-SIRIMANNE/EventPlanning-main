<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Event Details</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet" href="css/darkmode.css">
	<script src="js/darkmode.js" defer></script>
    
	<style>
        * {
            box-sizing: border-box;
        }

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
            font-size: 32px;
            font-weight: 700;
            letter-spacing: 1px;
            color: #fff;
            border-bottom: 2px solid #d4af37;
        }

        .container {
            max-width: 1250px;
            margin: 40px auto;
            padding: 30px;
            background: linear-gradient(135deg, #fff7ed, #e4d3ba);;
            border-radius: 20px;
            box-shadow: 0 8px 24px rgba(0,0,0,0.2);
        }

        h2 {
            text-align: center;
            color: #4E342E;
            margin-bottom: 25px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 16px;
        }

        th, td {
            padding: 15px 20px;
            border-bottom: 1px solid #ccc;
            text-align: left;
            color: #3E2723;
        }

        th {
            background-color: #f7c04a;
            color: #1B1B1B;
            font-weight: bold;
        }

        tr:hover {
            background-color: #f1e7d0;
        }

        .btn {
            background: #3e2723;
            color: #fff;
            padding: 10px 18px;
            text-decoration: none;
            border: none;
            border-radius: 10px;
            font-size: 15px;
            display: inline-block;
            margin-top: 20px;
            cursor: pointer;
            transition: background 0.3s ease;
        }

        .btn:hover {
            background-color: #f7c04a;
            color: #1B1B1B;
        }

		.search-container {
		    text-align: right;
		    margin-bottom: 20px;
		}
		
		#searchInput {
		    padding: 8px 15px;
		    font-size: 10px;
		    border: 2px solid #3E2723;
		    border-radius: 5px;
		    outline: none;
		    width: 250px;
		    transition: all 0.3s ease;
		}
		
		#searchInput:focus {
		    border-color: #f7c04a;
		    box-shadow: 0 0 5px rgba(247, 192, 74, 0.6);
		}
		
		.button-container {
		    display: flex;
		    justify-content: flex-start;
		    align-items: center;
		    padding: 15px 15px;
		}
		
		.button-container button {
		    background-color: #3E2723;
		    color: #fff;
		    padding: 8px 10px;
		    font-size: 15px;
		    border: none;
		    border-radius: 5px;
		    cursor: pointer;
		    transition: background 0.3s ease, transform 0.2s ease;
		    margin-right: 10px; /* Space between buttons */
		    margin-top: 1px;
		}
		
		.button-container button:hover {
		    background-color: #f7c04a;
		    color: #3e2723;
		    transform: scale(1.05);
		}
		
		.button-container form button {
		    background-color: #d32f2f;
		    color: #fff;
		    padding: 8px 10px;
		    font-size: 16px;
		    border: none;
		    border-radius: 5px;
		    cursor: pointer;
		    transition: background 0.3s ease, transform 0.2s ease;
		}
		
		.button-container form button:hover {
		    background-color: #f44336;
		    transform: scale(1.05);
		}


    </style>

    
</head>
<body>

<%@ page import="java.sql.*" %>
<%
    
    Class.forName("com.mysql.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/eventplanner", "root", "0000");

    Statement stmt = con.createStatement();
    ResultSet rs = stmt.executeQuery("SELECT * FROM admin");
%>

    <div class="header">Staff Details</div>

    <div class="container">
        <div class="search-container">
            <input type="text" id="searchInput" placeholder="Search..." />
        </div>

        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Contact</th>
                    <th>Role</th>
                    <th>Password</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
            <%
                while (rs.next()) {
            %>
                <tr>
                    <td><%= rs.getInt("id") %></td>
                    <td><%= rs.getString("name") %></td>
                    <td><%= rs.getString("email") %></td>
                    <td><%= rs.getString("contact_number") %></td>
                    <td><%= rs.getString("role") %></td>
                    <td><%= rs.getString("password") %></td>
                    
                    <td class="button-container">
                    
                        <a href="update.jsp?id=<%= rs.getInt("id") %>&name=<%= rs.getString("name") %>&email=<%= rs.getString("email") %>&contact_number=<%= rs.getString("contact_number") %>&role=<%= rs.getString("role") %>&password=<%= rs.getString("password") %>">
                            <button>Update</button>
                        </a>

                        <form action="deleteServelet" method="post" style="display:inline;">
                            <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
                            <button type="submit">Delete</button>
                        </form>
                    </td>
                </tr>
            <%
                }
            %>
            </tbody>
        </table>

        <a href="adminDashboard.jsp" class="btn"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
    </div>

    <script>
    function filterTable() {
        var input, filter, table, tr, td, i, j, txtValue;
        input = document.getElementById("searchInput");
        filter = input.value.toUpperCase();
        table = document.querySelector("table");
        tr = table.getElementsByTagName("tr");

        for (i = 1; i < tr.length; i++) {
            tr[i].style.display = "none"; 

            td = tr[i].getElementsByTagName("td");
            for (j = 0; j < td.length; j++) {
                if (td[j]) {
                    txtValue = td[j].textContent || td[j].innerText;
                    if (txtValue.toUpperCase().indexOf(filter) > -1) {
                        tr[i].style.display = "";
                        break;
                    }
                }
            }
        }
    }

    document.getElementById("searchInput").addEventListener("input", filterTable);
    </script>

</body>
</html>
