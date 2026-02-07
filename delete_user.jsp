<%@ page import="java.sql.*" %>
<%
String id = request.getParameter("id");
String action = request.getParameter("action");

if ("delete".equals(action) && id != null && !id.trim().isEmpty()) {
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3307/Women_Empowerment", "root", "1234");

        PreparedStatement ps = con.prepareStatement("DELETE FROM users WHERE id = ?");
        ps.setInt(1, Integer.parseInt(id));
        int result = ps.executeUpdate();

        con.close();

        if (result > 0) {
            response.sendRedirect("view_users.jsp?msg=deleted");
        } else {
            response.sendRedirect("view_users.jsp?msg=notfound");
        }
    } catch (Exception e) {
        out.println("<p style='color:red;'>Error deleting user: " + e.getMessage() + "</p>");
    }
} else {
    out.println("<p style='color:orange;'>Invalid ID or action.</p>");
}
%>
