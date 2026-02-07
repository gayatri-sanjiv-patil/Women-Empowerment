<%@ page import="java.sql.*, java.security.MessageDigest" %>
<%@ include file="dbconfig.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <title>Update Password</title>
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
            width: 340px;
            border: 1px solid #ffb6d9;
            box-shadow: 0 0 15px #ff4ecb, 0 0 30px #d63384;
        }

        p {
            color: white;
            text-align: left;
        }
    </style>
</head>
<body>
<%!
    public String hashPassword(String password) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hash = md.digest(password.getBytes("UTF-8"));
            StringBuilder hex = new StringBuilder();
            for (byte b : hash) {
                hex.append(String.format("%02x", b));
            }
            return hex.toString();
        } catch (Exception e) {
            return null;
        }
    }
%>

<%
    String email = request.getParameter("email");
    String newpass = request.getParameter("newpass");
    String hashedPassword = hashPassword(newpass); 

    try {
        Connection con = getConnection();
        PreparedStatement pst = con.prepareStatement("UPDATE users SET password=? WHERE email=?");
        pst.setString(1, hashedPassword); 
        pst.setString(2, email);
        int updated = pst.executeUpdate();

        if (updated > 0) {
%>
    <div class="login-box">
        <p style="color:green;"> Password updated successfully!</p>
        <a href="login.jsp">Go to Login</a>
    </div>
<%
        } else {
%>
    <div class="login-box">
        <p style="color:red;">❌ Failed to update password.</p>
        <a href="reset_password.jsp">Try again</a>
    </div>
<%
        }
        con.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
</body>
</html>