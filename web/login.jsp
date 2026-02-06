<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="Connection1.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body {
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg, #2196f3, #0d47a1);
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* Form container */
.form-container {
    width: 340px;
    padding: 30px;
    background: white;
    border-radius: 12px;
    box-shadow: 0px 6px 20px rgba(0,0,0,0.2);
}

/* Title */
h2 {
    text-align: center;
    color: #1565c0;
    margin-bottom: 15px;
}

/* Inputs */
input, button {
    width: 100%;
    padding: 12px;
    margin-top: 12px;
    border-radius: 6px;
    border: 1px solid #ccc;
}

/* Button */
button {
    background-color: #1976d2;
    color: white;
    border: none;
    cursor: pointer;
    font-weight: bold;
}

button:hover {
    background-color: #0d47a1;
}

/* Error message */
.error {
    color: red;
    text-align: center;
    margin-top: 12px;
}

/* Links */
p {
    text-align: center;
    margin-top: 12px;
}

a {
    color: #1565c0;
    text-decoration: none;
}

a:hover {
    text-decoration: underline;
}
</style>
</head>

<body>

<div class="form-container">
<h2>Login</h2>

<form method="post">
    <input type="email" name="username" placeholder="Enter Email" required>
    <input type="password" name="password" placeholder="Enter Password" required>
    <button type="submit">Login</button>
</form>

<p>
Don't have an account?
<a href="register.jsp">Register here</a>
</p>

<%
if ("POST".equalsIgnoreCase(request.getMethod())) {

    String username = request.getParameter("username");
    String password = request.getParameter("password");

    try {
        Connection con = DBConnection.getConnection();

        String sql = "SELECT login_user(?, ?)";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, username);
        ps.setString(2, password);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            int result = rs.getInt(1);

            if (result == 1) {
                session.setAttribute("username", username);
                response.sendRedirect("Home.jsp");
            } else {
%>
                <p class="error">Invalid email or password</p>
<%
            }
        }

        rs.close();
        ps.close();
        con.close();

    } catch (Exception e) {
%>
        <p class="error">Error: <%= e.getMessage() %></p>
<%
    }
}
%>

</div>

</body>
</html>
