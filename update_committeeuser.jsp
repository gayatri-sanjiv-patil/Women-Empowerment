<%@ page import="java.sql.*" %>
<%@ page import="jakarta.servlet.http.*,jakarta.servlet.*" %>
<html>
<head>
<title>Update Committee Info</title>
<style>
  body {font-family:'Segoe UI',sans-serif;background-color:#0d0d0d;margin:70px;padding:0;display:flex;justify-content:center;align-items:center;min-height:100vh;color:white;}
  .container {background:rgba(255,255,255,0.05);border:2px solid #ff69b4;border-radius:20px;padding:40px;width:400px;box-shadow:0 0 25px #ff69b4;}
  h2 {text-align:center;background:linear-gradient(to right,#ff66b2,#6f42c1);-webkit-background-clip:text;-webkit-text-fill-color:transparent;font-size:28px;margin-bottom:20px;}
  input,textarea {width:100%;padding:12px;margin:8px 0;border-radius:10px;border:1px solid #ff69b4;background:rgba(255,255,255,0.08);color:white;}
  button {background:linear-gradient(90deg,#9966ff,#ff66cc);color:white;border:none;padding:12px 20px;margin-top:10px;border-radius:30px;cursor:pointer;width:100%;font-weight:bold;font-size:16px;box-shadow:0 0 15px #ff66cc;transition:all .3s ease;}
  button:hover {background:white;color:black;box-shadow:0 0 20px #ff69b4;}
  .msg {text-align:center;margin:10px 0;}
  .success {color:#5CFF8D;}
  .error {color:#ff6b81;}
  .info {color:#66d9ff;}
</style>
</head>
<body>
<div class="container">
<h2>Update Committee Info</h2>
<%
  String email = (String) session.getAttribute("email");
  if (email == null) { response.sendRedirect("login.html"); return; }

  String reason = request.getParameter("reason");
  String role   = request.getParameter("role");

  try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3307/Women_Empowerment","root","1234");

    int count = 0;
    PreparedStatement chk = con.prepareStatement("SELECT update_count FROM committee_members WHERE email=?");
    chk.setString(1, email);
    ResultSet crs = chk.executeQuery();
    if (crs.next()) count = crs.getInt("update_count");

    if (reason != null && role != null) {
      if (count < 3) {
        PreparedStatement ps = con.prepareStatement(
          "UPDATE committee_members SET reason=?, role=?, join_date=NOW(), update_count=update_count+1 WHERE email=?"
        );
        ps.setString(1, reason);
        ps.setString(2, role);
        ps.setString(3, email);
        ps.executeUpdate();
        out.println("<p class='msg success'>Committee info updated.</p>");
      } else {
        out.println("<p class='msg error'>Update limit reached (3 times).</p>");
      }
    }

    out.println("<p class='msg info'>You have used " + count + " / 3 committee updates.</p>");
    con.close();
  } catch (Exception e) {
    out.println("<p class='msg error'>Error: " + e.getMessage() + "</p>");
  }
%>
<form method="post">
  <input type="text" name="reason" placeholder="Reason to Join" required>
  <input type="text" name="role" placeholder="Your Role" required>
  <button type="submit">Update Committee Info</button>
</form>
<form action="Activities.jsp" method="post">
  <button type="submit">Back</button>
</form>
</div>
</body>
</html>