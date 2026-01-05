<%@ page import="model.User" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Dashboard | LMS</title>
    <link rel="stylesheet" href="../css/style.css">
</head>

<body>

<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"student".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<div class="dashboard-wrapper">
    <div class="dashboard-container">

        <div class="dashboard-header">
            <img src="../images/lms-logo.png" alt="LMS Logo">
            <h2>Student Dashboard</h2>
        </div>

        <div class="dashboard-info">
            <p><strong>Username:</strong> <%= user.getUsername() %></p>
            <p><strong>Role:</strong> Student</p>
        </div>

        <div class="dashboard-actions">
            <div class="action-card">
                <h3>My Courses</h3>
                <p>View enrolled courses</p>
            </div>

            <div class="action-card">
                <h3>My Marks</h3>
                <p>Check grades & results</p>
            </div>

            <div class="action-card">
                <h3>Profile</h3>
                <p>View personal details</p>
            </div>
        </div>

        <div class="logout">
            <a href="logout.jsp">Logout</a>
        </div>

    </div>
</div>

</body>
</html>
