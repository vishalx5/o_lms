<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="model.User" %>

<!DOCTYPE html>
<html>
<head>
    <title>LMS Dashboard</title>

    <!-- ✅ CORRECT CSS PATH -->
    <link rel="stylesheet" href="../css/style.css">
</head>

<body>

<%
    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<div class="center-wrapper">

    <div class="container">

        <img src="../images/lms-logo.png" class="logo">

        <h2>Welcome to LMS Dashboard</h2>

        <p><strong>Username:</strong> <%= user.getUsername() %></p>
        <p><strong>Role:</strong> <%= user.getRole() %></p>

        <div class="card">
            <% if ("admin".equals(user.getRole())) { %>
                <a href="admin.jsp">Go to Admin Panel</a>
            <% } else { %>
                <a href="student.jsp">Go to Student Panel</a>
            <% } %>
        </div>

        <div class="logout">
            <a href="logout.jsp">Logout</a>
        </div>

    </div>

</div>

</body>
</html>
