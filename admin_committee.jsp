<%@ page import="java.sql.*" %>
<html>
<head><title>All Committee Members</title></head>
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
            /* fixed here: removed stray '/' */
            border: 1px solid #ffb6d9;
            box-shadow: 0 0 15px #ff4ecb, 0 0 30px #d63384;
        }
        table
        {
            color:white;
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
    input[type="submit"]:hover{
      background: white;
            color: black;
            box-shadow: 0 0 20px #ff69b4;
    }
    h2 {
      text-align: center;
      background: linear-gradient(to right, #ff66b2, #6f42c1);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      font-size: 32px;
      margin-bottom: 40px;
    }
    a {
            color: #ff66cc;
            text-decoration: none;
        }
        a:hover {
            text-decoration: underline;
        }

</style>
<body>
    <center>
        <div class="login-box">
            <h2 >Committee Members</h2>

            <!-- SEARCH FORM -->
            <form method="get" action="admin_committee.jsp" style="margin-bottom: 20px;">
                <input type="email" name="searchEmail" placeholder="Enter email to find" />
                <input type="submit" value="Find" />
                <input type="submit" value="Ok" />
            </form>

            <table border="1" cellpadding="10" >
                <tr><th>ID</th><th>Name</th><th>Email</th><th>Mobile No</th><th>Reason</th><th>Role</th><th>Join Date</th><th>Remove Member</th><th>Update Data</th></tr>

            <%
            Connection con = null;
            PreparedStatement pstmt = null;
            ResultSet rs = null;
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3307/Women_Empowerment", "root", "1234");

                String searchEmail = request.getParameter("searchEmail");
                String query;
                if (searchEmail != null && !searchEmail.trim().isEmpty()) {
                    query = "SELECT * FROM committee_members WHERE email = ?";
                    pstmt = con.prepareStatement(query);
                    pstmt.setString(1, searchEmail.trim());
                } else {
                    query = "SELECT * FROM committee_members";
                    pstmt = con.prepareStatement(query);
                }

                rs = pstmt.executeQuery();

                boolean found = false;
                while (rs.next()) {
                    found = true;
            %>
                <tr align="center">
                    <td><%=rs.getInt("id") %></td>
                    <td><%= rs.getString("name") %></td>
                    <td><%= rs.getString("email") %></td>
                    <td><%= rs.getString("phone") %></td>
                    <td><%= rs.getString("reason") %></td>
                    <td><%= rs.getString("role") %></td>
                    <td><%= rs.getString("join_date") %></td>
                    <td><a href="remove_committee.jsp?id=<%= rs.getInt("id") %>" onclick="return confirm('Are you sure to remove this member?');">Remove</a></td>
                    <td><a href="update_committee.jsp?id=<%= rs.getInt("id") %>">Update</a></td>
                </tr>
            <%
                }
                if (!found && searchEmail != null && !searchEmail.trim().isEmpty()) {
            %>
                <tr><td colspan="9" style="color: orange;">No member found with email: <%= searchEmail %></td></tr>
            <%
                }
            } catch(Exception e) {
                out.println("Error: " + e.getMessage());
            } finally {
                if(rs != null) rs.close();
                if(pstmt != null) pstmt.close();
                if(con != null) con.close();
            }
            %>
            </table>
            <br>
            <a href="admin_dashboard.html">Back</a>

            <%
            String msg = request.getParameter("msg");
            if (msg != null) {
                if (msg.equals("removed")) {
            %>
                <script>alert(" Member removed successfully!"); window.location.href='admin_committee.jsp';</script>
            <%
                } else if (msg.equals("notfound")) {
            %>
                <p style="color:orange;">Member not found.</p>
            <%
                } else if (msg.equals("error")) {
            %>
                <p style="color:red;">An error occurred while deleting the .</p>
            <%
                }
            }
            %>
        </div>
    </center>
</body>
</html>
