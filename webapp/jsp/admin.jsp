<%@ page import="model.User" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard | LMS</title>
    <link rel="stylesheet" href="../css/style.css">
</head>

<body>

<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<div class="dashboard-wrapper">
    <div class="dashboard-container">

        <div class="dashboard-header">
            <img src="../images/lms-logo.png" alt="LMS Logo">
            <h2>Admin Dashboard</h2>
        </div>

        <div class="dashboard-info">
            <p><strong>Username:</strong> <%= user.getUsername() %></p>
            <p><strong>Role:</strong> Admin</p>
        </div>

        <div class="dashboard-actions">
            <div class="action-card">
                <h3>Manage Users</h3>
                <p>Add / Remove Students & Instructors</p>
            </div>

            <div class="action-card">
                <h3>Add / Update Courses</h3>
                <p>Create and modify courses</p>
            </div>

            <div class="action-card">
                <h3>View Student Marks</h3>
                <p>Check performance & results</p>
            </div>
        </div>

        <div class="logout">
            <a href="logout.jsp">Logout</a>
        </div>

    </div>
</div>

</body>
</html>
