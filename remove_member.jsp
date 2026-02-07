<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>All Committee Members</title>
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
        }
        table {
            color: white;
            border-collapse: collapse;
        }
        th, td {
            padding: 10px;
            border: 1px solid #ffb6d9;
        }
        th {
            background-color: #d63384;
        }
        a {
            color: #ff4ecb;
            text-decoration: none;
        }
    </style>
</head>
<body>
<div class="login-box">
    <h2 style="color: #d63384;">Committee Members</h2>
    <table>
        <tr>
            <th>ID</th><th>Name</th><th>Email</th><th>Mobile No</th>
            <th>Reason</th><th>Role</th><th>Join Date</th>
            <th>Add</th><th>Remove</th><th>Update</th>
        </tr>
<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3307/Women_Empowerment", "root", "1234");

        Statement stmt = con.createStatement();
        ResultSet rs = stmt.executeQuery("SELECT * FROM committee_members");

        while (rs.next()) {
%>
        <tr align="center">
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("email") %></td>
            <td><%= rs.getString("phone") %></td>
            <td><%= rs.getString("reason") %></td>
            <td><%= rs.getString("role") %></td>
            <td><%= rs.getString("join_date") %></td>
            <td><a href="add_committee.jsp?id=<%= rs.getInt("id") %>">Add</a></td>
            <td><a href="remove_committee.jsp?id=<%= rs.getInt("id") %>">Remove</a></td>
            <td><a href="update_committee.jsp?id=<%= rs.getInt("id") %>">Update</a></td>
        </tr>
<%
        }
        con.close();
    } catch (Exception e) {
        out.println("<tr><td colspan='10' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
    }
%>
    </table>
    <br>
    <a href="alldetails.html">Back</a>

<%-- Show messages from remove --%>
<%
    String msg = request.getParameter("msg");
    if (msg != null) {
        if ("removed".equals(msg)) {
%>
            <script>alert("Member removed successfully!"); window.location.href='admin_committee.jsp';</script>
<%
        } else if ("notfound".equals(msg)) {
%>
            <p style="color:orange;">Member not found.</p>
<%
        } else if ("error".equals(msg)) {
%>
            <p style="color:red;">An error occurred while deleting the member.</p>
<%
        }
    }
%>
</div>
</body>
</html>
