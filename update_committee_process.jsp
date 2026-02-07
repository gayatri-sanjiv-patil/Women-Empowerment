<%@ page import="java.sql.*" %>
<%
    request.setCharacterEncoding("UTF-8");

    String id = request.getParameter("id");
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String phone = request.getParameter("phone");
    String reason = request.getParameter("reason");
    String role = request.getParameter("role");
    String join_date = request.getParameter("join_date");

    if (id == null || id.trim().isEmpty() || name == null || email == null || phone == null || join_date == null) {
        out.println("<p style='color:red;'>Missing required fields.</p>");
        return;
    }

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3307/Women_Empowerment", "root", "1234");

        PreparedStatement ps = con.prepareStatement("UPDATE committee_members SET name=?, email=?, phone=?, reason=?, role=?, join_date=? WHERE id=?");
        ps.setString(1, name);
        ps.setString(2, email);
        ps.setString(3, phone);
        ps.setString(4, reason != null ? reason : "");
        ps.setString(5, role != null ? role : "");
        ps.setString(6, join_date);
        ps.setInt(7, Integer.parseInt(id));

        int result = ps.executeUpdate();
        con.close();

        if (result > 0) {
            response.sendRedirect("admin_committee.jsp?msg=updated");
        } else {
            response.sendRedirect("admin_committee.jsp?msg=notfound");
        }
    } catch (Exception e) {
        out.println("<p style='color:red;'>Update Failed: " + e.getMessage() + "</p>");
    }
%>
