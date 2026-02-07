<%@ page import="java.sql.*" %>
<html>
<head><title>All Safety Information</title></head>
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
    h2 {
      text-align: center;
      background: linear-gradient(to right, #ff66b2, #6f42c1);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      font-size: 32px;
      margin-bottom: 40px;
    }

    .login-box {
        background: rgba(0, 0, 0, 0.75);
        padding: 30px;
        border-radius: 20px;
        text-align: center;
        border: 1px solid #ffb6d9;
        box-shadow: 0 0 15px #ff4ecb, 0 0 30px #d63384;
        width: 100%;
        max-width: 1200px;
    }

    table {
        color: white;
        border-collapse: collapse;
        width: 100%;
    }

    th, td {
        padding: 10px;
        border: 1px solid #ff4ecb;
    }

    input[type="text"] {
        padding: 10px;
        width: 250px;
        border-radius: 8px;
        border: 1px solid #ff66cc;
        background-color: rgba(255,255,255,0.1);
        color: white;
    }

    input[type="submit"] {
        padding: 10px 20px;
        margin-left: 10px;
        border-radius: 8px;
        border: none;
        background-color: #d63384;
        color: white;
        cursor: pointer;
    }

    a {
        color:#d63384;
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
    input[type="submit"]:hover{
      background: white;
            color: black;
            box-shadow: 0 0 20px #ff69b4;
    }
     input[type="text"] {
      width: 20%%;
      padding: 12px;
      margin: 12px 0;
      border: 1px solid #ff80bf;
      border-radius: 10px;
      background-color: rgba(255, 255, 255, 0.08);
      color: white;
      font-size: 14px;
    }
</style>
<body>
<center>
    <div class="login-box">
        <h2 >Safety Information Forms</h2>

        <!-- SEARCH FORM -->
        <form method="get" action="admin_safety.jsp" style="margin-bottom: 20px;">
            <input type="text" name="searchemail" placeholder="Enter email to find" />
            <input type="submit" value="Find" />
            <input type="submit" value="Ok" />
        </form>

        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Mobile No</th>
                <th>Location</th>
                <th>Emergency Name</th>
                <th>Emergency Phone</th>
                <th>Form Submit Date</th>
                <th>Form Update Date</th>
                <th>Remove Data</th>
                <th>Update Data</th>
            </tr>

<%
    Connection con = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3307/Women_Empowerment", "root", "1234");

        String searchemail = request.getParameter("searchemail");
        String query;
        boolean isSearch = (searchemail != null && !searchemail.trim().isEmpty());

        if (isSearch) {
            query = "SELECT * FROM safety_info WHERE email = ?";
            pstmt = con.prepareStatement(query);
            pstmt.setString(1, "%" + searchemail.trim() + "%");
        } else {
            query = "SELECT * FROM safety_info";
            pstmt = con.prepareStatement(query);
        }

        rs = pstmt.executeQuery();
        boolean found = false;

        while (rs.next()) {
            found = true;
%>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("email") %></td>
                <td><%= rs.getString("phone") %></td>
                <td><%= rs.getString("location") %></td>
                <td><%= rs.getString("emergency_name") %></td>
                <td><%= rs.getString("emergency_phone") %></td>
                <td><%= rs.getString("submitted_at") %></td>
                <td><%= rs.getString("updated_at") %></td>
                 <td><a href="delete_safety.jsp?action=Remove&id=<%= rs.getInt("id") %>" 
   onclick="return confirm('Are you sure you want to delete this record?');">
   Delete
</a></td>
                <td><a href="update_safety.jsp?id=<%= rs.getInt("id") %>">Update</a></td>
            </tr>
<%
        }

        if (!found && isSearch) {
%>
            <tr>
                <td colspan="9" style="color: orange;">No records found for phone: <%= searchemail %></td>
            </tr>
<%
        }

    } catch(Exception e) {
        out.println("<tr><td colspan='9' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
    } finally {
        if (rs != null) try { rs.close(); } catch (Exception e) {}
        if (pstmt != null) try { pstmt.close(); } catch (Exception e) {}
        if (con != null) try { con.close(); } catch (Exception e) {}
    }
%>
        </table>
        <br>
        <a href="admin_dashboard.html">Back</a>
    </div>
</center>
</body>
</html>
