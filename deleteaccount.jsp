<%@ page import="java.sql.*" %>
<%
String email = (String) session.getAttribute("email");
if (email != null) {
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3307/Women_Empowerment", "root", "1234");

        PreparedStatement ps = con.prepareStatement("DELETE FROM users WHERE email=?");
        ps.setString(1, email);
        int i = ps.executeUpdate();
        session.invalidate();
        if (i > 0) {
%>
            <script>alert("Account deleted successfully."); window.location.href = "signup.jsp";</script>
<%
        } else {
%>
            <script>alert("Something went wrong.");</script>
<%
        }

    } catch(Exception e) {
%>
        <script>alert("Database error: <%=e.getMessage()%>");</script>
<%
    }
} else {
    response.sendRedirect("login.html");
}
%>