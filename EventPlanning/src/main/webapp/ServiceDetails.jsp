<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Service Records Management</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" integrity="sha512-KY4QjDNmQyhlC+8R3P/sLzXoEzVvzLchEro7NqYcXz8gdN1DnSbuhNz7AAKaTbT7+m2s4U+E7cm+5tKfsZc7xA==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <style>
        :root {
            --primary: #5a4232;
            --primary-light: #8a6d5a;
            --secondary: #6e4c3a;
            --accent: #f1ede8;
            --light: #f9f4f0;
            --danger: #d9534f;
            --danger-dark: #c9302c;
            --dark: #4a3528;
            --shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            --radius: 8px;
            --transition: all 0.3s ease;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
            background-color: #f1ede8;
            color: var(--dark);
            line-height: 1.6;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        .navbar {
            background-color: var(--primary);
            color: white;
            padding: 1rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: var(--shadow);
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .navbar-brand {
            font-size: 1.5rem;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .navbar-brand i {
            font-size: 1.25rem;
        }

        .logout-btn {
            background-color: var(--danger);
            color: white;
            border: none;
            padding: 0.5rem 1.25rem;
            border-radius: 50px;
            font-weight: 500;
            cursor: pointer;
            transition: var(--transition);
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .logout-btn:hover {
            background-color: var(--danger-dark);
            transform: translateY(-2px);
        }

        main {
            flex: 1;
            padding: 2rem;
            display: flex;
            justify-content: center;
        }

        .card {
            background: white;
            border-radius: var(--radius);
            box-shadow: var(--shadow);
            width: 100%;
            max-width: 1200px;
            overflow: hidden;
        }

        .card-header {
            background-color: var(--primary-light);
            color: white;
            padding: 1.5rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .card-title {
            font-size: 1.5rem;
            font-weight: 600;
            margin: 0;
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .card-body {
            padding: 1.5rem;
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 1rem;
            table-layout: fixed;
        }

        th, td {
            padding: 1rem;
            text-align: left;
            border-bottom: 1px solid #e5e7eb;
        }

        th {
            background-color: var(--secondary);
            color: white;
            font-weight: 500;
            position: sticky;
            top: 0;
        }

        th:first-child {
            border-top-left-radius: 8px;
        }

        th:last-child {
            border-top-right-radius: 8px;
        }

        tr:nth-child(even) {
            background-color: rgba(138, 109, 90, 0.05);
        }

        tr:hover {
            background-color: rgba(138, 109, 90, 0.1);
        }

        .actions {
            display: flex;
            gap: 0.75rem;
            justify-content: flex-start;
        }

        .btn {
            padding: 0.5rem 1rem;
            border: none;
            border-radius: 50px;
            font-weight: 500;
            cursor: pointer;
            transition: var(--transition);
            display: flex;
            align-items: center;
            gap: 0.5rem;
            font-size: 0.875rem;
        }

        .btn-update {
            background-color: var(--primary);
            color: white;
        }

        .btn-delete {
            background-color: var(--danger);
            color: white;
        }

        .btn-update:hover {
            background-color: var(--secondary);
            transform: translateY(-2px);
        }

        .btn-delete:hover {
            background-color: var(--danger-dark);
            transform: translateY(-2px);
        }

        form {
            display: inline;
            margin: 0;
        }

        a {
            text-decoration: none;
        }

        .empty-state {
            padding: 3rem;
            text-align: center;
            color: #6c757d;
        }

        @media (max-width: 768px) {
            .navbar, .card-header {
                flex-direction: column;
                gap: 1rem;
            }
            
            .actions {
                flex-direction: column;
            }
            
            th, td {
                padding: 0.75rem 0.5rem;
            }
        }

        footer {
            text-align: center;
            padding: 1rem;
            background-color: var(--primary);
            color: white;
            margin-top: auto;
        }
    </style>
</head>
<body>
    <!-- Navigation Bar -->
    <nav class="navbar">
        <div class="navbar-brand">
            <i class="fas fa-clipboard-list"></i>
            Service Records Management
        </div>
        <form action="PROLOGOUTservlet" method="post">
            <button class="logout-btn">
                <i class="fas fa-sign-out-alt"></i> Logout
            </button>
        </form>
    </nav>

    <!-- Main Content -->
    <main>
        <div class="card">
            <div class="card-header">
                <h2 class="card-title">
                    <i class="fas fa-database"></i>
                    Service Records
                </h2>
            </div>
            <div class="card-body">
                <table>
                    <thead>
                        <tr>
                            <th width="8%">ID</th>
                            <th width="12%">Event ID</th>
                            <th width="25%">Service Type</th>
                            <th width="20%">Region</th>
                            <th width="15%">Budget Range</th>
                            <th width="20%">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${not empty allServices}">
                                <c:forEach var="services" items="${allServices}">
                                    <tr>
                                        <td>${services.id}</td>
                                        <td>${services.eventid}</td>
                                        <td>${services.servicetype}</td>
                                        <td>${services.region}</td>
                                        <td>${services.budgetrange}</td>
                                        <td class="actions">
                                            <a href="spupdate.jsp?id=${services.id}&eventid=${services.eventid}&servicetype=${services.servicetype}&region=${services.region}&budgetrange=${services.budgetrange}">
                                                <button type="button" class="btn btn-update">
                                                    <i class="fas fa-edit"></i> Update
                                                </button>
                                            </a>
                                            <form action="DELETESERVLET" method="post">
                                                <input type="hidden" name="id" value="${services.id}">
                                                <button type="submit" class="btn btn-delete">
                                                    <i class="fas fa-trash-alt"></i> Delete
                                                </button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr>
                                    <td colspan="6" class="empty-state">
                                        <i class="fas fa-info-circle fa-2x mb-3"></i>
                                        <p>No service records found.</p>
                                    </td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </main>

    <footer>
        <p>&copy; 2025 Service Records Management System</p>
    </footer>
</body>
</html>