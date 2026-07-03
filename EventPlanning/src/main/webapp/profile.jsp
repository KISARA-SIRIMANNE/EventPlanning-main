<%@ page import="java.sql.*, javax.servlet.http.*, javax.servlet.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String email = (String) session.getAttribute("user");
    String role = (String) session.getAttribute("role");
    String name = "";
    String contact = "";

    try {
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/eventplanner", "root", "0000");

        PreparedStatement ps = con.prepareStatement("SELECT name, contact_number FROM admin WHERE email = ?");
        ps.setString(1, email);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            name = rs.getString("name");
            contact = rs.getString("contact_number");
        }

        con.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>



<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User Profile</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet" href="css/darkmode.css">
	<script src="js/darkmode.js" defer></script>
    
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            margin: 0;
            padding: 0;
            background: #f0ece3;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .profile-card {
            background: linear-gradient(135deg, #fff7ed, #e4d3ba);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 8px 24px rgba(0,0,0,0.2);
            text-align: center;
            width: 350px;
        }

        .profile-card i {
            font-size: 60px;
            color: #4e342e;
            margin-bottom: 20px;
        }

        .profile-card h2 {
            margin: 10px 0 5px;
            color: #3e2723;
        }

        .profile-card p {
            margin: 6px 0;
            font-size: 16px;
            color: #5e453a;
        }

        .update-btn {
            margin-top: 20px;
            padding: 10px 20px;
            background: #3e2723;
            color: white;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            transition: all 0.3s ease-in-out;
        }

        .update-btn:hover {
            background: #f7c04a;
            color: #3e2723;
        }
    </style>
</head>
<body>

    <div class="profile-card">
    
        <i class="fas fa-user-circle"></i>
        
        <h2><%= name %></h2>
        <p><strong>Role:</strong> <%= role %></p>
        <p><strong>Email:</strong> <%=email %></p>
        <p><strong>Contact:</strong> <%= contact %></p>
        
        <div style="display: flex; justify-content: center; gap: 10px; margin-top: 20px;">
		    <form action="eventDetails.jsp" method="get">
		        <button class="update-btn">Update Profile</button>
		    </form>
		    
		    <form action="adminDashboard.jsp" method="get">
		        <button class="update-btn">Go Back</button>
		    </form>
		</div>

        
    </div>

</body>
</html>
