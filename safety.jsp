<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String name = request.getParameter("name");
    String email= request.getParameter("email");
    String phone = request.getParameter("phone");
    String location = request.getParameter("location");
    String emergencyName = request.getParameter("emergencyName");
    String emergencyPhone = request.getParameter("emergencyPhone");

    Connection conn = null;
    PreparedStatement stmt = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        String url = "jdbc:mysql://localhost:3307/Women_Empowerment";
        String dbUser = "root";
        String dbPassword = "1234";  


        conn = DriverManager.getConnection(url, dbUser, dbPassword);

        String sql = "INSERT INTO safety_info (name,email, phone, location, emergency_name, emergency_phone) VALUES (?, ?, ?, ?, ?,?)";
        stmt = conn.prepareStatement(sql);
        stmt.setString(1, name);
        stmt.setString(2, email);
        stmt.setString(3, phone);
        stmt.setString(4, location);
        stmt.setString(5, emergencyName);
        stmt.setString(6, emergencyPhone);

        int rows = stmt.executeUpdate();

        if (rows > 0) {
%>
            <script>
                alert("Information submitted successfully!");
                window.location.href = "safety.html";
            </script>
<%
        } else {
%>
            <script>
                alert("Submission failed. Please try again.");
                history.back();
            </script>
<%
        }
    } catch (Exception e) {
        e.printStackTrace();
%>
        <script>
            alert("Error: <%= e.getMessage().replace("\"", "\\\"") %>");
            history.back();
        </script>
<%
    } finally {
        try { if (stmt != null) stmt.close(); } catch (Exception ignore) {}
        try { if (conn != null) conn.close(); } catch (Exception ignore) {}
    }
%>