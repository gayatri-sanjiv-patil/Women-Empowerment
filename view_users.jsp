<%@ page import="java.sql.*" %>
<html>
<head>
    <title>All Registered Users</title>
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
        a {
            color: #ff66cc;
            text-decoration: none;
        }
        a:hover {
            text-decoration: underline;
        }
        input[type="submit"] {
            background: linear-gradient(90deg, #9966ff, #ff66cc);
            color: white;
            border: none;
            padding: 12px 20px;
            margin-top: 20px;
            border-radius: 30px;
            cursor: pointer;
            width: 10%;
            font-weight: bold;
            font-size: 16px;
            box-shadow: 0 0 15px #ff66cc;
            transition: all 0.3s ease;
        }
        input[type="submit"]:hover {
            background: white;
            color: black;
            box-shadow: 0 0 20px #ff69b4;
        }
        input[type="email"] {
            width: 40%;
            padding: 12px;
            margin: 12px 0;
            border: 1px solid #ff80bf;
            border-radius: 10px;
            background-color: rgba(255, 255, 255, 0.08);
            color: white;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <div class="login-box">
        <h2 style="color: #d63384;">Registered Users</h2>

        <!-- SEARCH FORM -->
        <form method="get" action="view_users.jsp" style="margin-bottom: 20px;">
            <input type="email" name="searchEmail" placeholder="Enter email to find" />
            <input type="submit" value="Find" />
            <input type="submit" value="Ok" />

        </form>

        <table>
            <tr>
                <th>ID</th><th>Name</th><th>Email</th><th>Mobile</th><th>Address</th><th>Update</th><th>Delete</th>
            </tr>

            <%
                Connection con = null;
                PreparedStatement pstmt = null;
                ResultSet rs = null;
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    con = DriverManager.getConnection("jdbc:mysql://localhost:3307/Women_Empowerment", "root", "1234");

                    String searchEmail = request.getParameter("searchEmail");
                    String query;
                    if (searchEmail != null && !searchEmail.trim().isEmpty()) {
                        query = "SELECT * FROM users WHERE email = ?";
                        pstmt = con.prepareStatement(query);
                        pstmt.setString(1, searchEmail.trim());
                    } else {
                        query = "SELECT * FROM users";
                        pstmt = con.prepareStatement(query);
                    }

                    rs = pstmt.executeQuery();

                    boolean found = false;
                    while (rs.next()) {
                        found = true;
            %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("fullname") %></td>
                <td><%= rs.getString("email") %></td>
                <td><%= rs.getString("mobile") %></td>
                <td><%= rs.getString("address") %></td>
                <td>
                    <a href="update_user.jsp?id=<%= rs.getInt("id") %>">Update</a>
                </td>
                <td>
                    <a href="delete_user.jsp?action=delete&id=<%= rs.getInt("id") %>"
                       onclick="return confirm('Are you sure you want to delete this user?');">
                       Delete
                    </a>
                </td>
            </tr>
            <%
                    }

                    if (!found && searchEmail != null && !searchEmail.trim().isEmpty()) {
            %>
                <tr><td colspan="7" style="color: orange;">No user found with email: <%= searchEmail %></td></tr>
            <%
                    }

                } catch(Exception e) {
                    out.println("<tr><td colspan='7' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
                } finally {
                    if (rs != null) rs.close();
                    if (pstmt != null) pstmt.close();
                    if (con != null) con.close();
                }
            %>
        </table>

        <br>
        <a href="admin_dashboard.html">Back</a>

        <%
            String msg = request.getParameter("msg");
            if (msg != null) {
                if (msg.equals("deleted")) {
        %>
            <script>alert("User deleted successfully!"); window.location.href='view_users.jsp';</script>
        <%
                } else if (msg.equals("notfound")) {
        %>
            <p style="color:orange;">User not found.</p>
        <%
                } else if (msg.equals("error")) {
        %>
            <p style="color:red;">An error occurred while deleting the user.</p>
        <%
                }
            }
        %>
    </div>
</body>
</html>
