<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Service</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" integrity="sha512-KY4QjDNmQyhlC+8R3P/sLzXoEzVvzLchEro7NqYcXz8gdN1DnSbuhNz7AAKaTbT7+m2s4U+E7cm+5tKfsZc7xA==" crossorigin="anonymous" referrerpolicy="no-referrer" />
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

    .form-wrapper {
        display: flex;
        justify-content: center;
        align-items: center;
        height: calc(100vh - 80px); /* subtract header height */
    }

    .form-container {
        background: linear-gradient(to bottom right, #fbe9d7, #e8d5c0);
        padding: 30px 40px;
        border-radius: 12px;
        box-shadow: 0px 8px 16px rgba(0, 0, 0, 0.2);
        width: 100%;
        max-width: 500px;
    }

    h2 {
        text-align: center;
        margin-bottom: 20px;
        color: #5a4232;
    }

    label {
        font-weight: bold;
        display: block;
        margin-bottom: 5px;
        color: #333;
    }

    input[type="text"] {
        width: 100%;
        padding: 10px;
        border: 1px solid #ccc;
        border-radius: 6px;
        margin-bottom: 15px;
        font-size: 15px;
    }

    input[readonly] {
        background-color: #f0f0f0;
    }

    .submit-btn {
        width: 100%;
        padding: 12px;
        background: linear-gradient(to right, #6e4c3a, #8a5a40);
        color: white;
        font-weight: bold;
        border: none;
        border-radius: 30px;
        font-size: 16px;
        cursor: pointer;
        transition: 0.3s ease;
        display: flex;
        justify-content: center;
        align-items: center;
        gap: 10px;
    }

    .submit-btn:hover {
        background: linear-gradient(to right, #5a4232, #6e4c3a);
        transform: translateY(-2px);
    }
</style>
</head>
<body>

<div class="header">
    Update Service
</div>

<%
    String id = request.getParameter("id");
    String eventid = request.getParameter("eventid");
    String servicetype = request.getParameter("servicetype");
    String region = request.getParameter("region");
    String budgetrange = request.getParameter("budgetrange");
%>

<div class="form-wrapper">
    <div class="form-container">
        <form action="UPDATESERVLET" method="post">
            <label for="id">ID:</label>
            <input type="text" id="id" name="id" value="<%=id%>" readonly>

            <label for="eventid">Event ID:</label>
            <input type="text" id="eventid" name="eventid" value="<%=eventid%>" required>

            <label for="servicetype">Service Type:</label>
            <input type="text" id="servicetype" name="servicetype" value="<%=servicetype%>" required>

            <label for="region">Region:</label>
            <input type="text" id="region" name="region" value="<%=region%>" required>

            <label for="budgetrange">Budget Range:</label>
            <input type="text" id="budgetrange" name="budgetrange" value="<%=budgetrange%>" required>

            <button class="submit-btn" type="submit">
                <i class="fas fa-check-circle"></i> Update Service
            </button>
        </form>
    </div>
</div>

</body>
</html>