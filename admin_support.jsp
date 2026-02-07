<%@ page import="java.sql.*" %>
<html>
<head><title>All Supporters</title></head>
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
            /
            border: 1px solid #ffb6d9;
            box-shadow: 0 0 15px #ff4ecb, 0 0 30px #d63384;
        }
        table
        {
            color:white;
        }

</style>
<body>
    <center>
        <div class="login-box">
    <h2 style="color: #d63384;">Supporters</h2>
    <table border="1" cellpadding="10" >
        <tr><th>ID</th><th>Name</th><th>Email</th><th>Amount</th><th>Location</th><th>Payment Transcription No</th><th>Donation Date</th></tr>

<%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3307/Women_Empowerment", "root", "1234");

    Statement stmt = con.createStatement();
    ResultSet rs = stmt.executeQuery("SELECT * FROM support_donations");

    while (rs.next()) {
%>
        <tr align="center">
            <td><%=rs.getInt("id") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("email") %></td>
            <td><%= rs.getString("amount") %></td>

            <td><%= rs.getString("location") %></td>
            <td><%= rs.getString("paymentno") %></td>
            <td><%= rs.getString("donation_date") %></td>
             
        
        </tr>
<%
    }
} catch(Exception e) {
    out.println("Error: " + e.getMessage());
}
%>
    </table>
    <br>
    <a href="admin_dashboard.html">Back</a>
</div>
</body>
</html>