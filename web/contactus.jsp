<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="Connection1.DBConnection" %>

<%
String responseMsg = "";

if ("POST".equalsIgnoreCase(request.getMethod())) {

    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String subject = request.getParameter("subject");
    String message = request.getParameter("message");

    Connection conn = null;
    PreparedStatement stmt = null;

    try {
        conn = DBConnection.getConnection();

        String sql = "INSERT INTO contact_messages (name, email, subject, message) VALUES (?, ?, ?, ?)";
        stmt = conn.prepareStatement(sql);

        stmt.setString(1, name);
        stmt.setString(2, email);
        stmt.setString(3, subject);
        stmt.setString(4, message);

        int rows = stmt.executeUpdate();

        if (rows > 0) {
            responseMsg = "Thank you for your message. We will contact you soon.";
        } else {
            responseMsg = "Message sending failed.";
        }

    } catch (Exception e) {
        responseMsg = "Error: " + e.getMessage();
    } finally {
        try {
            if (stmt != null) stmt.close();
            if (conn != null) conn.close();
        } catch (Exception ex) {}
    }
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Contact Us | Grand Luxe Hotel</title>

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

<style>
body {
    font-family: 'Georgia', serif;
    margin: 0;
    padding: 0;
    background-color: #f4f4f4;
    color: #333;
}

/* Header */
.contact-header {
    background-image: url('https://images.trvl-media.com/lodging/71000000/70580000/70572500/70572444/8e4e4037.jpg');
    background-size: cover;
    background-position: center;
    height: 90vh;
    display: flex;
    justify-content: center;
    align-items: center;
    color: white;
    font-size: 3em;
    font-weight: bold;
    text-align: center;
    text-shadow: 2px 2px 10px rgba(0,0,0,0.6);
}

/* Section */
.contact-section {
    padding: 80px 20px;
    text-align: center;
    background-color: white;
}

.contact-section h2 {
    font-size: 2.8em;
    margin-bottom: 20px;
}

.contact-section h2::after {
    content: "";
    display: block;
    width: 100px;
    height: 5px;
    background: gold;
    margin: 10px auto;
    border-radius: 5px;
}

/* Form */
.contact-form {
    max-width: 700px;
    margin: auto;
    background-color: #fafafa;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 6px 15px rgba(0,0,0,0.1);
}

.contact-form input,
.contact-form textarea {
    width: 100%;
    padding: 12px;
    margin: 15px 0;
    border-radius: 5px;
    border: 1px solid #ddd;
    font-size: 1.1em;
}

.contact-form textarea {
    height: 150px;
    resize: vertical;
}

.contact-form button {
    background-color: gold;
    color: black;
    padding: 12px 25px;
    font-size: 1.2em;
    border-radius: 50px;
    border: none;
    cursor: pointer;
    transition: 0.3s;
}

.contact-form button:hover {
    background-color: #ffd700;
}

/* Response Message */
.response {
    margin-top: 15px;
    font-weight: bold;
    color: green;
}

/* Footer */
.footer {
    background-color: #222;
    color: gold;
    padding: 20px;
    text-align: center;
}

.footer a {
    color: gold;
    text-decoration: none;
}

.footer a:hover {
    color: white;
}

/* Responsive */
@media (max-width: 768px) {
    .contact-form {
        width: 90%;
    }
}
</style>
</head>

<body>

<section class="contact-header">
    Contact Us at Grand Luxe Hotel
</section>

<section class="contact-section">
<h2>Get in Touch</h2>

<div class="contact-form">
<form method="POST">

<input type="text" name="name" placeholder="Your Name" required>

<input type="email" name="email" placeholder="Your Email" required>

<input type="text" name="subject" placeholder="Subject" required>

<textarea name="message" placeholder="Your Message" required></textarea>

<button type="submit">Send Message</button>

</form>

<% if(!responseMsg.equals("")) { %>
<p class="response"><%= responseMsg %></p>
<% } %>

</div>
</section>

<footer class="footer">
<p>© 2024 Grand Luxe Hotel | Privacy Policy | Contact Us</p>
</footer>

</body>
</html>
