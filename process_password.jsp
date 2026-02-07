<%@ page import="java.sql.*, java.security.MessageDigest" %>
<%@ include file="dbconfig.jsp" %>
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
        int result = pst.executeUpdate();

        if (result > 0) {
%>
<html>
<head><title>Password Updated</title></head>
<body>
    <div class="login-box">
        <p style="color:green;">✅ Password updated successfully!</p>
        <a href="login.html">Go to Login</a>
    </div>
</body>
</html>
<%
        } else {
%>
<html>
<head><title>Update Failed</title></head>
<body>
    <div class="login-box">
        <p style="color:red;">❌ Failed to update password.</p>
        <a href="update_password.jsp">Try Again</a>
    </div>
</body>
</html>
<%
        }
        con.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
