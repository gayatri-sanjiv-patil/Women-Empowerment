<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.*,javax.servlet.http.*" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>

<%
    // Fetch form data
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String message = request.getParameter("message");
    String ratingStr = request.getParameter("rating");
    int rating = 0;
    try {
        rating = Integer.parseInt(ratingStr);
    } catch (NumberFormatException e) {
        rating = 0;
    }

    // DB connection parameters
    String dbURL = "jdbc:mysql://localhost:3307/Women_Empowerment";
    String dbUser = "root";        // change if needed
    String dbPass = "1234";    

    Connection conn = null;
    PreparedStatement stmt = null;
    boolean success = false;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(dbURL, dbUser, dbPass);

        String sql = "INSERT INTO feedback(name, email, rating, message) VALUES (?, ?, ?, ?)";
        stmt = conn.prepareStatement(sql);
        stmt.setString(1, name);
        stmt.setString(2, email);
        stmt.setInt(3, rating);
        stmt.setString(4, message);

        int rowsInserted = stmt.executeUpdate();
        if (rowsInserted > 0) {
            success = true;
        }

    } catch (Exception e) {
        out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
    } finally {
        if (stmt != null) try { stmt.close(); } catch (Exception e) {}
        if (conn != null) try { conn.close(); } catch (Exception e) {}
    }
%>

<html>
<head>
  <title>Feedback Result</title>
  <style>
    body {
      background-color: #1a1a1a;
      font-family: Arial;
      color: white;
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
    }
    .box {
      background-color: #2a2a2a;
      padding: 30px;
      border-radius: 20px;
      box-shadow: 0 0 20px #ff66b2;
      text-align: center;
      width: 400px;
    }
    h2 {
      color: #ff66b2;
    }
    a {
      display: inline-block;
      margin-top: 20px;
      padding: 10px 20px;
      background: #ff66b2;
      color: white;
      text-decoration: none;
      border-radius: 25px;
    }
    a:hover {
      background: white;
      color: black;
    }
  </style>
</head>
<body>
  <div class="box">
    <% if (success) { %>
      <h2>Thank You, <%= name %>!</h2>
      <p>Your feedback has been successfully submitted.</p>
      <p><strong>Rating:</strong> <%= rating %> Star(s)</p>
    <% } else { %>
      <h2>Oops!</h2>
      <p>There was a problem saving your feedback. Please try again later.</p>
    <% } %>
    <a href="admin_dashboard.html">Back to Dashboard</a>
  </div>
</body>
</html>
