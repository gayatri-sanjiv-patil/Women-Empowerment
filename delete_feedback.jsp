<%@ page import="java.sql.*" %>
<%
String id = request.getParameter("id");
String action = request.getParameter("action");

if ("Remove".equals(action) && id != null && !id.trim().isEmpty()) {
    try {
        int recordId = Integer.parseInt(id); // validate numeric

        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3307/Women_Empowerment", "root", "1234");

        PreparedStatement ps = con.prepareStatement("DELETE FROM feedback WHERE id = ?");
        ps.setInt(1, recordId);

        int result = ps.executeUpdate();

        ps.close();
        con.close();

        if (result > 0) {
            response.sendRedirect("admin_feedback.jsp?msg=deleted");
        } else {
            response.sendRedirect("admin_feedback.jsp?msg=notfound");
        }
    } catch (NumberFormatException nfe) {
        response.sendRedirect("admin_feedback.jsp?msg=invalidid");
    } catch (Exception e) {
        response.sendRedirect("admin_feedback.jsp?msg=error");
    }
} else {
    response.sendRedirect("admin_feedback.jsp?msg=invalid");
}
%>