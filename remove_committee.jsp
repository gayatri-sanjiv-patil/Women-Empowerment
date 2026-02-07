<%@ page import="java.sql.*" %>
<%
String id = request.getParameter("id");

if (id != null && !id.trim().isEmpty()) {
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3307/Women_Empowerment", "root", "1234");

        PreparedStatement ps = con.prepareStatement("DELETE FROM committee_members WHERE id = ?");
        ps.setInt(1, Integer.parseInt(id));

        int result = ps.executeUpdate();
        con.close();

        if (result > 0) {
            response.sendRedirect("admin_committee.jsp?msg=removed");
        } else {
            response.sendRedirect("admin_committee.jsp?msg=notfound");
        }
    } catch (Exception e) {
        response.sendRedirect("admin_committee.jsp?msg=error");
    }
} else {
    response.sendRedirect("admin_committee.jsp?msg=error");
}
%>
