<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String name = request.getParameter("fullName");

    if (name != null && !name.trim().isEmpty()) {
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String reason = request.getParameter("reason");
        String role = request.getParameter("role");

        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            String url = "jdbc:mysql://localhost:3307/Women_Empowerment";
            String dbUser = "root";
            String dbPassword = "1234";

            conn = DriverManager.getConnection(url, dbUser, dbPassword);

            String sql = "INSERT INTO committee_members (name, email, phone, reason, role) VALUES (?, ?, ?, ?, ?)";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, name);
            stmt.setString(2, email);
            stmt.setString(3, phone);
            stmt.setString(4, reason);
            stmt.setString(5, role);

            int i = stmt.executeUpdate();
            if (i > 0) {
%>
<script>
    alert("Welcome to Our Committee! Thank Your For Joining");
    window.location.href = "committee.html";
</script>
<%
            } else {
%>
<script>
    alert("Failed to Joining! Please Try Again");
    history.back();
</script>
<%
            }
        } catch (Exception e) {
%>
<script>
    alert("Error: <%= e.getMessage().replace("\"", "\\\"") %>");
</script>
<%
            e.printStackTrace();
        } finally {
            try { if (stmt != null) stmt.close(); } catch (Exception ignore) {}
            try { if (conn != null) conn.close(); } catch (Exception ignore) {}
        }
    }
%>