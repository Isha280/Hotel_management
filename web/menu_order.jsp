<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="Connection1.DBConnection" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Menu Order</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body {
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg,#2196f3,#0d47a1);
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
}

/* Container */
.page-container {
    width:100%;
    max-width:500px;
    padding:25px;
    background:white;
    border-radius:12px;
    box-shadow:0 8px 20px rgba(0,0,0,0.2);
}

/* Title */
h2 {
    text-align:center;
    margin-bottom:15px;
    color:#1565c0;
}

/* Inputs */
input {
    width:100%;
    padding:12px;
    margin:8px 0;
    border:1px solid #ccc;
    border-radius:6px;
}

/* Button */
button {
    width:100%;
    padding:12px;
    background:#1976d2;
    color:white;
    border:none;
    border-radius:6px;
    font-size:16px;
    cursor:pointer;
    margin-top:10px;
}

button:hover {
    background:#0d47a1;
}

/* Messages */
.error-message, .success-message {
    text-align:center;
    margin-top:12px;
    font-weight:bold;
}

.error-message { color:red; }
.success-message { color:green; }
</style>
</head>

<body>

<div class="page-container">

<h2>Place Your Menu Order</h2>

<%
String menuName = request.getParameter("menu_name");
String priceStr = request.getParameter("price");

double price = 0.0;
try {
    if (priceStr != null)
        price = Double.parseDouble(priceStr);
} catch (Exception e) {
    price = 0.0;
}

if (menuName == null || menuName.isEmpty()) {
%>
    <p class="error-message">No menu item selected.</p>
<%
} else {
%>

<form method="post" action="menu_order.jsp">
    <input type="text" name="name" placeholder="Full Name" required>
    <input type="email" name="email" placeholder="Email" required>
    <input type="text" name="phone" placeholder="Phone Number" required>

    <input type="text" name="menu_name" value="<%= menuName %>" readonly>
    <input type="number" step="0.01" name="price" value="<%= price %>" readonly>

    <button type="submit">Place Order</button>
</form>

<%
}
%>

<%
if ("POST".equalsIgnoreCase(request.getMethod())) {

    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String phone = request.getParameter("phone");
    menuName = request.getParameter("menu_name");

    try {
        price = Double.parseDouble(request.getParameter("price"));
    } catch (Exception e) {
        price = 0;
    }

    Connection conn = null;
    PreparedStatement stmt = null;

    try {
        conn = DBConnection.getConnection();

        String sql = "INSERT INTO menu_orders (name, email, phone, menu_name, price) VALUES (?, ?, ?, ?, ?)";
        stmt = conn.prepareStatement(sql);

        stmt.setString(1, name);
        stmt.setString(2, email);
        stmt.setString(3, phone);
        stmt.setString(4, menuName);
        stmt.setDouble(5, price);

        int rowsInserted = stmt.executeUpdate();

        if (rowsInserted > 0) {
%>
            <p class="success-message">Order placed successfully!</p>
<%
        }

    } catch (Exception e) {
%>
        <p class="error-message">Error: <%= e.getMessage() %></p>
<%
    } finally {
        try {
            if (stmt != null) stmt.close();
            if (conn != null) conn.close();
        } catch (Exception ex) {}
    }
}
%>

</div>

</body>
</html>
