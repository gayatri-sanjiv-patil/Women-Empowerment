<%@ page import="java.sql.*" %>
<%
String id = request.getParameter("id");
String name = "", email = "", phone = "", reason = "", role = "", joinDate = "";

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3307/Women_Empowerment", "root", "1234");

    PreparedStatement ps = con.prepareStatement("SELECT * FROM committee_members WHERE id = ?");
    ps.setInt(1, Integer.parseInt(id));
    ResultSet rs = ps.executeQuery();

    if (rs.next()) {
        name = rs.getString("name");
        email = rs.getString("email");
        phone = rs.getString("phone");
        reason = rs.getString("reason");
        role = rs.getString("role");
        joinDate = rs.getString("join_date");
    } else {
        out.println("<p style='color:red;'>Member not found.</p>");
        return;
    }

    con.close();
} catch (Exception e) {
    out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Update Member</title>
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
    <h2>Update Member</h2>
    <form action="update_committee_process.jsp" method="post">
        <input type="hidden" name="id" value="<%= id %>">
        <label>Name:</label>
        <input type="text" name="name" value="<%= name %>" required>
        <label>Email:</label>
        <input type="email" name="email" value="<%= email %>" required>
        <label>Phone:</label>
        <input type="text" name="phone" value="<%= phone %>" required>
        <label>Reason:</label>
        <input type="text" name="reason" value="<%= reason %>">
        <label>Role:</label>
        <input type="text" name="role" value="<%= role %>">
        <label>Join Date:</label>
        <input type="date" name="join_date" value="<%= joinDate %>" required>
        <input type="submit" value="Update Member">
    </form>
</div>
</body>
</html>
