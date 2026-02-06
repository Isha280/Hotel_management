<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="Connection1.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register</title>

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

/* Form Container */
.form-container {
    width: 340px;
    padding: 30px;
    background: white;
    border-radius: 12px;
    box-shadow: 0px 6px 20px rgba(0,0,0,0.2);
}

/* Heading */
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

/* Messages */
.message {
    text-align: center;
    margin-top: 12px;
    font-weight: bold;
}

.success { color: green; }
.error { color: red; }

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
<h2>Register</h2>

<form method="post">
    <input type="text" name="name" placeholder="Username" required>
    <input type="email" name="email" placeholder="Email" required>
    <input type="password" name="password" placeholder="Password" required>
    <button type="submit">Register</button>
</form>

<p>
Already have an account?
<a href="http://localhost:8084/Hotel_Management_System_deploy1/login.jsp">
Login here
</a>
</p>

<%
String message = "";
String cssClass = "";

if ("POST".equalsIgnoreCase(request.getMethod())) {

    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String password = request.getParameter("password");

    try {
        Connection con = DBConnection.getConnection();

        PreparedStatement check =
            con.prepareStatement("SELECT id FROM users WHERE email=?");
        check.setString(1, email);
        ResultSet rs = check.executeQuery();

        if (rs.next()) {
            message = "Email already registered!";
            cssClass = "error";
        } else {
            PreparedStatement ps =
                con.prepareStatement(
                    "INSERT INTO users(name,email,password) VALUES (?,?,?)"
                );

            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                response.sendRedirect("http://localhost:8084/Hotel_Management_System_deploy1/login.jsp");
            }
            ps.close();
        }

        rs.close();
        check.close();
        con.close();

    } catch (Exception e) {
        message = "Error: " + e.getMessage();
        cssClass = "error";
    }
}
%>

<% if (!message.equals("")) { %>
    <div class="message <%=cssClass%>"><%=message%></div>
<% } %>

</div>

</body>
</html>
