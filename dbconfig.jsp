<%@ page import="java.sql.*" %>
<%! 
    public Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection("jdbc:mysql://localhost:3307/Women_Empowerment", "root", "1234");
    }
%>
