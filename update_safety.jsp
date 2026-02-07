<%@ page import="java.sql.*" %>
<%
    int id = 0;
    String name = "", phone = "", location = "", emergencyName = "", emergencyPhone = "";

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        id = Integer.parseInt(request.getParameter("id"));
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3307/Women_Empowerment", "root", "1234");

        if ("POST".equalsIgnoreCase(request.getMethod())) {
            name = request.getParameter("name");
            phone = request.getParameter("phone");
            location = request.getParameter("location");
            emergencyName = request.getParameter("emergency_name");
            emergencyPhone = request.getParameter("emergency_phone");

            ps = con.prepareStatement("UPDATE safety_info SET name=?, phone=?, location=?, emergency_name=?, emergency_phone=?, updated_at=NOW() WHERE id=?");
            ps.setString(1, name);
            ps.setString(2, phone);
            ps.setString(3, location);
            ps.setString(4, emergencyName);
            ps.setString(5, emergencyPhone);
            ps.setInt(6, id);
            int updated = ps.executeUpdate();

            if (updated > 0) {
                response.sendRedirect("safety_info.jsp?msg=updated");
                return;
            } else {
                request.setAttribute("error", "Update failed. Record not found.");
            }
        }

        ps = con.prepareStatement("SELECT * FROM safety_info WHERE id=?");
        ps.setInt(1, id);
        rs = ps.executeQuery();

        if (rs.next()) {
            name = rs.getString("name");
            phone = rs.getString("phone");
            location = rs.getString("location");
            emergencyName = rs.getString("emergency_name");
            emergencyPhone = rs.getString("emergency_phone");
        } else {
            request.setAttribute("error", "No record found.");
        }

    } catch (Exception e) {
        request.setAttribute("error", "Error: " + e.getMessage());
    } finally {
        if (rs != null) try { rs.close(); } catch(Exception ignored) {}
        if (ps != null) try { ps.close(); } catch(Exception ignored) {}
        if (con != null) try { con.close(); } catch(Exception ignored) {}
    }
%>

<html>
<head>
    <title>Update Safety Info</title>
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

        .login-box {
            background: rgba(0, 0, 0, 0.75);
            padding: 30px;
            border-radius: 20px;
            text-align: center;
            border: 1px solid #ffb6d9;
            box-shadow: 0 0 15px #ff4ecb, 0 0 30px #d63384;
            width: 450px;
        }

        input[type="text"] {
            padding: 10px;
            width: 100%;
            margin-top: 10px;
            border-radius: 8px;
            border: 1px solid #ff66cc;
            background-color: rgba(255,255,255,0.1);
            color: white;
            font-size: 14px;
        }

        input[type="submit"] {
            padding: 12px;
            margin-top: 20px;
            border-radius: 10px;
            border: none;
            background: linear-gradient(90deg, #9966ff, #ff66cc);
            color: white;
            font-weight: bold;
            cursor: pointer;
            width: 100%;
        }

        input[type="submit"]:hover {
            background: white;
            color: black;
            box-shadow: 0 0 20px #ff69b4;
        }

        .error-message {
            color: orange;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
    <form method="post" class="login-box">
        <h2 style="color:#ff66cc;">Update Safety Info</h2>

        <% if (request.getAttribute("error") != null) { %>
            <p class="error-message"><%= request.getAttribute("error") %></p>
        <% } %>

        <input type="text" name="name" value="<%= name %>" placeholder="Name" required>
        <input type="text" name="phone" value="<%= phone %>" placeholder="Phone" required>
        <input type="text" name="location" value="<%= location %>" placeholder="Location" required>
        <input type="text" name="emergency_name" value="<%= emergencyName %>" placeholder="Emergency Contact Name" required>
        <input type="text" name="emergency_phone" value="<%= emergencyPhone %>" placeholder="Emergency Contact Phone" required>

        <input type="submit" value="Update">
    </form>
</body>
</html>
