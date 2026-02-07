<%@ page import="java.sql.*" %>
<%
String id = request.getParameter("id");
String action = request.getParameter("action");

if ("update".equals(action)) {
    String fullname = request.getParameter("fullname");
    String email = request.getParameter("email");
    String mobile = request.getParameter("mobile");
    String address = request.getParameter("address");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        try (Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3307/Women_Empowerment", "root", "1234");
             PreparedStatement ps = con.prepareStatement(
                "UPDATE users SET fullname=?, email=?, mobile=?, address=? WHERE id=?")) {

            ps.setString(1, fullname);
            ps.setString(2, email);
            ps.setString(3, mobile);
            ps.setString(4, address);
            ps.setInt(5, Integer.parseInt(id));

            int updated = ps.executeUpdate();
            if (updated > 0) {
                response.sendRedirect("view_users.jsp?msg=updated");
            } else {
                response.sendRedirect("view_users.jsp?msg=failed");
            }
        }
    } catch(Exception e) {
        response.sendRedirect("view_users.jsp?msg=error");
    }
} else if (id != null && id.matches("\\d+")) {
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        try (Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3307/Women_Empowerment", "root", "1234");
             PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE id=?")) {

            ps.setInt(1, Integer.parseInt(id));
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
%>
<html>
<head>
    <title>Update User</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #0f0f0f;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .signup-box {
            background: rgba(0, 0, 0, 0.7);
            padding: 30px;
            border-radius: 20px;
            box-shadow: 0 0 15px #ff4ecb, 0 0 25px #d63384;
            text-align: center;
            width: 360px;
            border: 1px solid #ffb6d9;
        }
        .signup-box img {
            width: 100px;
            border-radius: 50%;
            margin-bottom: 15px;
            box-shadow: 0 0 10px #fff;
        }
        .signup-box h2 {
            font-size: 22px;
            margin-bottom: 20px;
            background: linear-gradient(to right, #d63384, #6f42c1);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        .signup-box input {
            width: 90%;
            padding: 10px;
            margin: 8px 0;
            border: 1px solid #ccc;
            border-radius: 8px;
            background-color: #1a1a1a;
            color: white;
        }
        .signup-box input[type="submit"] {
            background: linear-gradient(90deg, #9966ff, #ff66cc);
            color: white;
            border: none;
            padding: 12px 20px;
            margin-top: 20px;
            border-radius: 30px;
            cursor: pointer;
            width: 100%;
            font-weight: bold;
            font-size: 16px;
            box-shadow: 0 0 15px #ff66cc;
            transition: all 0.3s ease;
        }
        .signup-box input[type="submit"]:hover {
            background: white;
            color: black;
            box-shadow: 0 0 20px #ff69b4;
        }
    </style>
</head>
<body>
<div class="signup-box">
    <img src="women.png" alt="Empowerment Image">
    <h2>Update User</h2>
    <form action="update_user.jsp" method="post">
        <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
        <input type="hidden" name="action" value="update">
        <input type="text" name="fullname" placeholder="Full Name" value="<%= rs.getString("fullname") %>">
        <input type="email" name="email" placeholder="Email" value="<%= rs.getString("email") %>">
        <input type="text" name="mobile" placeholder="Mobile" value="<%= rs.getString("mobile") %>">
        <input type="text" name="address" placeholder="Address" value="<%= rs.getString("address") %>">
        <input type="submit" value="Update">
    </form>
    <br>
    <a href="view_users.jsp" style="color:pink;">Back</a>
</div>
</body>
</html>
<%
            } else {
                out.println("User not found.");
            }
        }
    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    }
} else {
    response.sendRedirect("view_users.jsp?msg=invalid");
}
%> 