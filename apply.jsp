<%@ page import="java.sql.,java.io." %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Job Application Submission</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #0d0d0d;
            color: white;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .message-box {
            background: rgba(255,255,255,0.05);
            padding: 40px;
            border-radius: 20px;
            text-align: center;
            border: 2px solid #ff69b4;
            box-shadow: 0 0 25px #ff33cc, 0 0 40px #ff99cc inset;
        }
        h2 {
            background: linear-gradient(to right, #ff66b2, #6f42c1);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        a { color:#ff66cc; text-decoration:none; font-weight:bold; }
    </style>
</head>
<body>
<div class="message-box">
<%
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    Part resumePart = request.getPart("resume"); // file upload

    Connection conn = null;
    PreparedStatement ps = null;

    try {
        // Get uploaded file info
        InputStream resumeInput = null;
        String fileName = null;
        if(resumePart != null){
            resumeInput = resumePart.getInputStream();
            fileName = resumePart.getSubmittedFileName();
        }

        // DB connection
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/women_safety","root","");

        // Insert query
        String sql = "INSERT INTO job_applications(name, email, resume, filename) VALUES(?,?,?,?)";
        ps = conn.prepareStatement(sql);
        ps.setString(1, name);
        ps.setString(2, email);
        if(resumeInput != null){
            ps.setBlob(3, resumeInput);
            ps.setString(4, fileName);
        } else {
            ps.setNull(3, java.sql.Types.BLOB);
            ps.setNull(4, java.sql.Types.VARCHAR);
        }

        int i = ps.executeUpdate();
        if(i > 0){
%>
        <h2>✅ Application Submitted Successfully!</h2>
        <p>Thank you, <%= name %>. Your application has been received.</p>
        <p><a href="job.html">Back to Jobs</a></p>
<%
        } else {
%>
        <h2>❌ Failed to Submit Application</h2>
        <p>Please try again.</p>
        <p><a href="job.html">Back to Jobs</a></p>
<%
        }
    } catch(Exception e){
%>
    <h2>⚠ Error Occurred!</h2>
    <p><%= e.getMessage() %></p>
<%
        e.printStackTrace();
    } finally {
        try { if(ps != null) ps.close(); } catch(Exception ignored){}
        try { if(conn != null) conn.close(); } catch(Exception ignored){}
    }
%>
</div>
</body>
</html>