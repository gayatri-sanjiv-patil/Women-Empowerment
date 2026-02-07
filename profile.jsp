<%@ page import="java.sql.*" %>
<%@ page import="jakarta.servlet.http.*,jakarta.servlet.*" %>
<%
    String email = (String) session.getAttribute("email");
    String role = (String) session.getAttribute("role");

    if (email == null) {
        response.sendRedirect("login.html");
        return;
    }

    String fullname = "", mobile = "", address = "";
    int updateCount = 0;
    String lastUpdated = "";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3307/Women_Empowerment", "root", "1234");

        PreparedStatement ps = con.prepareStatement("SELECT fullname, email, mobile, address, role, update_count, updated_at FROM users WHERE email=?");
        ps.setString(1, email);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            fullname = rs.getString("fullname");
            email = rs.getString("email");
            mobile = rs.getString("mobile");
            address = rs.getString("address");
            role = rs.getString("role");
            updateCount = rs.getInt("update_count");
            lastUpdated = rs.getString("updated_at");
        }
        con.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
<html>
<head>
    <title>My Profile</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #0d0d0d;
            color: white;
            display: flex; justify-content: center; align-items: center;
            height: 100vh;
        }
        .container {
            background: rgba(255, 255, 255, 0.05);
            border: 2px solid #ff69b4;
            border-radius: 20px;
            padding: 40px;
            width: 400px;
            box-shadow: 0 0 25px #ff69b4;
        }
        h2 {
            text-align: center;
            background: linear-gradient(to right, #ff66b2, #6f42c1);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            font-size: 28px;
            margin-bottom: 20px;
        }
        button {
            background: linear-gradient(90deg, #9966ff, #ff66cc);
            color: white;
            border: none;
            padding: 12px;
            margin-top: 10px;
            border-radius: 25px;
            cursor: pointer;
            width: 100%;
            font-weight: bold;
        }
        button:disabled {
            background: gray;
            cursor: not-allowed;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>My Profile (<%= role %>)</h2>
    <p><b>Full Name:</b> <%= fullname %></p>
    <p><b>Email:</b> <%= email %></p>
    <p><b>Mobile:</b> <%= mobile %></p>
    <p><b>Address:</b> <%= address %></p>
    <% if ("user".equalsIgnoreCase(role)) { %>
        <p><b>Last Updated:</b> <%= lastUpdated %></p>
        <p><b>Updates Used:</b> <%= updateCount %> / 3</p>
    <% } %>

    <!-- Update Profile (limited for users) -->
    <form action="update_profile.jsp" method="post">
        <input type="hidden" name="email" value="<%= email %>">
        <button type="submit" <%= ("user".equalsIgnoreCase(role) && updateCount >= 3) ? "disabled" : "" %>>Update Profile</button>
    </form>

    <!-- Activities only for User -->
    <% if ("user".equalsIgnoreCase(role)) { %>
    <form action="Activities.jsp" method="post">
        <button type="submit">My Activities</button>
    </form>
    <% } %>

    <form action="<%= "admin".equalsIgnoreCase(role) ? "admin_dashboard.html" : "user_dashboard.html" %>" method="post">
        <button type="submit">Back to Dashboard</button>
    </form>
     <% if ("user".equalsIgnoreCase(role)) { %>
     <p style="text-align:left"><b>Note :</b> you can update your information only three times,you cannot update information more than three times when you need to update any information after three updates then send message on update your information box.</p>
     <% } %>
</div>
</body>
</html>