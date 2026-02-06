<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="Connection1.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Table Reservation</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: #f4f4f4;
    margin: 0;
    padding: 30px;
    text-align: center;
}

/* Container */
.container {
    width: 85%;
    margin: auto;
    background: white;
    padding: 20px;
    border-radius: 10px;
    box-shadow: 0px 0px 10px rgba(0,0,0,0.1);
}

/* Heading */
h3 {
    margin-bottom: 20px;
}

/* Success message */
.success {
    color: green;
    margin-bottom: 15px;
    font-weight: bold;
}

/* Table styling */
table {
    width: 100%;
    border-collapse: collapse;
}

th, td {
    padding: 12px;
    border: 1px solid #ccc;
}

th {
    background: #007bff;
    color: white;
}

tr:nth-child(even) {
    background: #f9f9f9;
}

tr:hover {
    background: #e6f2ff;
}

/* Back button */
.btn {
    display: inline-block;
    margin-top: 20px;
    padding: 10px 20px;
    background: #28a745;
    color: white;
    text-decoration: none;
    border-radius: 5px;
}

.btn:hover {
    background: #218838;
}
</style>

</head>
<body>

<div class="container">

<%
Connection conn = null;

try {
    conn = DBConnection.getConnection();

    /* Insert reservation */
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String name = request.getParameter("name");
        String email = request.getParameter("email");

        PreparedStatement ps = conn.prepareStatement(
            "INSERT INTO table_reservations(name,email) VALUES(?,?)");

        ps.setString(1, name);
        ps.setString(2, email);
        ps.executeUpdate();
        ps.close();

        out.println("<div class='success'>Reservation Successful!</div>");
    }
%>

<h3>All Reservations</h3>

<table>
<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Email</th>
    <th>Reservation Time</th>
</tr>

<%
    Statement st = conn.createStatement();
    ResultSet rs = st.executeQuery(
        "SELECT * FROM table_reservations ORDER BY reservation_time DESC");

    while(rs.next()){
%>
<tr>
    <td><%=rs.getInt("reservation_id")%></td>
    <td><%=rs.getString("name")%></td>
    <td><%=rs.getString("email")%></td>
    <td><%=rs.getTimestamp("reservation_time")%></td>
</tr>
<%
    }
    rs.close();
    st.close();
    conn.close();
} catch(Exception e){
    out.println("<p style='color:red'>Error: "+e.getMessage()+"</p>");
}
%>

</table>

<a href="dining.jsp" class="btn">Back to Dining</a>

</div>

</body>
</html>
