<%@ page import="java.sql.*, java.security.MessageDigest" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Sign Up - Women Empowerment</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #0f0f0f; /* Dark background */
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .signup-box {
            background: rgba(0, 0, 0, 0.7);
            padding: 30px;
            border-radius: 20px;
            box-shadow: 0 0 15px #ff4ecb, 0 0 25px #d63384;
            text-align: center;
            width: 360px;
            border: 1px solid #ffb6d9;
        }

        .signup-box img {
            width: 100px;
            border-radius: 50%;
            margin-bottom: 15px;
            box-shadow: 0 0 10px #fff;
        }

        .signup-box h2 {
            font-size: 22px;
            margin-bottom: 20px;
            background: linear-gradient(to right, #d63384, #6f42c1);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .signup-box input[type="text"],
        .signup-box input[type="email"],
        .signup-box input[type="password"] {
            width: 90%;
            padding: 10px;
            margin: 8px 0;
            border: 1px solid #ccc;
            border-radius: 8px;
            background-color: #1a1a1a;
            color: white;
        }

        .signup-box input[type="submit"],
        .signup-box .login-btn {
            background: linear-gradient(90deg, #9966ff, #ff66cc);
            color: white;
            border: none;
            padding: 12px 20px;
            margin-top: 20px;
            border-radius: 30px;
            cursor: pointer;
            width: 100%;
            font-weight: bold;
            font-size: 16px;
            box-shadow: 0 0 15px #ff66cc;
            transition: all 0.3s ease;
        }

        .signup-box input[type="submit"]:hover,
        .signup-box .login-btn:hover {
            background: white;
            color: black;
            box-shadow: 0 0 20px #ff69b4;
        }
    </style>
</head>
<body>
<%! 
    // Function to hash password with SHA-256
    public String hashPassword(String password) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hash = md.digest(password.getBytes("UTF-8"));
            StringBuilder hex = new StringBuilder();

            for (byte b : hash) {
                hex.append(String.format("%02x", b));
            }
            return hex.toString();
        } catch (Exception e) {
            return null;
        }
    }
%>

<%
String name = request.getParameter("name");
String email = request.getParameter("email");
String mobile = request.getParameter("mobile");
String address = request.getParameter("address");
String password = request.getParameter("password");
String role = request.getParameter("role"); // 🎯 get role input

if (name != null && email != null && mobile != null && address != null && password != null && role != null) {
    if (name.equals("") || email.equals("") || mobile.equals("") || address.equals("") || password.equals("") || role.equals("")) {
%>
        <script>alert("❌ Please fill all fields.");</script>
<%
    } else if (!email.contains("@")) {
%>
        <script>alert("❌ Please enter a valid email address.");</script>
<%
    } else {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3307/Women_Empowerment", "root", "1234");

            // Check for duplicate email
            PreparedStatement check = con.prepareStatement("SELECT * FROM users WHERE email = ?");
            check.setString(1, email);
            ResultSet rs = check.executeQuery();

            if (rs.next()) {
%>
                <script>alert("⚠ Email already registered. Try another.");</script>
<%
            } else {
                // Insert new user with hashed password
                String hashedPassword = hashPassword(password);
                PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO users (fullname, email, mobile, address, password, role) VALUES (?, ?, ?, ?, ?, ?)");
                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, mobile);
                ps.setString(4, address);
                ps.setString(5, hashedPassword);
                ps.setString(6, role);

                int i = ps.executeUpdate();

                if (i > 0) {
%>
                    <script>alert("✅ Sign-up successful!"); window.location.href='login.jsp';</script>
<%
                } else {
%>
                    <script>alert("❌ Failed to register. Try again.");</script>
<%
                }
            }

        } catch(Exception e) {
%>
            <script>alert("Database Error: <%= e.getMessage() %>");</script>
<%
        }
    }
}
%>

    <div class="signup-box">
        <img src="women.png" alt="Empowerment Image">
        <h2>Sign Up - Women Empowerment</h2>
        <form action="signup.jsp" method="post">
            <input type="text" name="name" placeholder="Full Name or Username" required><br>
            <input type="email" name="email" placeholder="Email Address" required><br>
            <input type="text" name="mobile" placeholder="Mobile Number" required><br>
            <input type="text" name="address" placeholder="Enter Address" required><br>
            <input type="password" name="password" placeholder="Create Password" required><br>
            <input type="text" name="role" placeholder="Enter your Role (user/admin)" required><br>
            <input type="submit" value="Sign Up">
        </form>
        <form action="login.jsp">
            <input type="submit" class="login-btn" value="Cancel">
        </form>
    </div>
</body>
</html>