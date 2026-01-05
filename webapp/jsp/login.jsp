<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Login | LMS</title>

    <!-- CSS -->
    <link rel="stylesheet" href="../css/style.css">
</head>

<body>

<!-- CENTER WRAPPER -->
<div class="center-wrapper">

    <!-- LOGIN CARD -->
    <div class="container">

        <!-- LOGO -->
        <img src="../images/lms-logo.png" class="logo" alt="LMS Logo">

        <h2>LMS Login</h2>

        <!-- ERROR MESSAGE -->
        <% if (request.getParameter("error") != null) { %>
            <p class="error">Invalid username or password</p>
        <% } %>

        <!-- LOGIN FORM -->
        <form action="<%=request.getContextPath()%>/LoginServlet" method="post">

            <label>Username</label>
            <input type="text" name="username" required>

            <label>Password</label>
            <input type="password" name="password" required>

            <button type="submit">Login</button>

        </form>

    </div>

</div>

</body>
</html>
