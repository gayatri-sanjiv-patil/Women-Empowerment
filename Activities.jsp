<%@ page import="java.sql.*" %>
<%@ page import="jakarta.servlet.http.*,jakarta.servlet.*" %>
<%
    // ✅ Session check
    String sessionEmail = (String) session.getAttribute("email");
    String role = (String) session.getAttribute("role");

    if (sessionEmail == null || !"user".equalsIgnoreCase(role)) {
        response.sendRedirect("login.html");
        return;
    }

    // ===== Safety Info Variables =====
    String name = "", phoneDB = "", location = "", emergency_name = "", emergency_phone = "";

    // ===== Feedback Variables =====
    String rating = "", message = "", submitted_date = "";

    // ===== Support Donations Variables =====
    String amount = "", paymentno = "", donation_date = "";

    // ===== Committee Variables =====
    String reason = "", committeeRole = "", join_date = "";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3307/Women_Empowerment", "root", "1234");

        // ✅ SAFETY INFO
        PreparedStatement ps1 = con.prepareStatement(
            "SELECT name, phone, location, emergency_name, emergency_phone FROM safety_info WHERE email=?"
        );
        ps1.setString(1, sessionEmail);
        ResultSet rs1 = ps1.executeQuery();
        if (rs1.next()) {
            name = rs1.getString("name");
            phoneDB = rs1.getString("phone");
            location = rs1.getString("location");
            emergency_name = rs1.getString("emergency_name");
            emergency_phone = rs1.getString("emergency_phone");
        }

        // ✅ FEEDBACK
        PreparedStatement ps2 = con.prepareStatement(
            "SELECT rating, message, submitted_date FROM feedback WHERE email=?"
        );
        ps2.setString(1, sessionEmail);
        ResultSet rs2 = ps2.executeQuery();
        if (rs2.next()) {
            rating = rs2.getString("rating");
            message = rs2.getString("message");
            submitted_date = rs2.getString("submitted_date");
        }

        // ✅ SUPPORT DONATIONS
        PreparedStatement ps3 = con.prepareStatement(
            "SELECT amount, paymentno, donation_date FROM support_donations WHERE email=?"
        );
        ps3.setString(1, sessionEmail);
        ResultSet rs3 = ps3.executeQuery();
        if (rs3.next()) {
            amount = rs3.getString("amount");
            paymentno = rs3.getString("paymentno");
            donation_date = rs3.getString("donation_date");
        }

        // ✅ COMMITTEE INFO
        PreparedStatement ps4 = con.prepareStatement(
            "SELECT reason, role, join_date FROM committee_members WHERE email=?"
        );
        ps4.setString(1, sessionEmail);
        ResultSet rs4 = ps4.executeQuery();
        if (rs4.next()) {
            reason = rs4.getString("reason");
            committeeRole = rs4.getString("role");
            join_date = rs4.getString("join_date");
        }

        con.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
<html>
<head>
    <title>My Activities - User</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #0d0d0d;
            margin: 70px;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            color: white;
            flex-direction: column;
        }
        .container {
            background: rgba(255, 255, 255, 0.05);
            border: 2px solid #ff69b4;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 0 25px #ff69b4;
            margin: 20px;
            
        }
        h2 {
            text-align: center;
            background: linear-gradient(to right, #ff66b2, #6f42c1);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            font-size: 24px;
            margin-bottom: 20px;
        }
        button {
            background: linear-gradient(90deg, #9966ff, #ff66cc);
            color: white;
            border: none;
            padding: 10px 16px;
            margin-top: 10px;
            border-radius: 25px;
            cursor: pointer;
            width: 100%;
            font-weight: bold;
            font-size: 15px;
        }
        button:hover {
            background: white;
            color: black;
        }
    </style>
</head>
<body>
    <center>
        <div class="container">
            <h2>My Activities</h2>

            <!-- Safety Info -->
            <section class="container">

                <h2>My Safety Information</h2>
                <p><b>Full Name:</b> <%= name %></p>
                <p><b>Mobile No:</b> <%= phoneDB %></p>
                <p><b>Location:</b> <%= location %></p>
                <p><b>Emergency Name:</b> <%= emergency_name %></p>
                <p><b>Emergency Phone:</b> <%= emergency_phone %></p>
                <form action="update_safetyuser.jsp" method="post">
                    <button type="submit">Update</button>
                </form>
            </section>

            <!-- Feedback -->
            <section class="container">
                <h2>My Feedback</h2>
                <p><b>Rating:</b> <%= rating %></p>
                <p><b>Message:</b> <%= message %></p>
                <p><b>Submitted Date:</b> <%= submitted_date %></p>
                <form action="update_feedbackuser.jsp" method="post">
                    <button type="submit">Update</button>
                </form>
            </section>

            <!-- Support -->
            <section class="container">
                <h2>My Support</h2>
                <p><b>Amount:</b> <%= amount %></p>
                <p><b>Payment No:</b> <%= paymentno %></p>
                <p><b>Donation Date:</b> <%= donation_date %></p>
            </section>

            <!-- Committee Info -->
            <section class="container">
                <h2>My Committee Information</h2>
                <p><b>Reason:</b> <%= reason %></p>
                <p><b>Role:</b> <%= committeeRole %></p>
                <p><b>Join Date:</b> <%= join_date %></p>
                <form action="update_committeeuser.jsp" method="post">
                    <button type="submit">Update</button>
                </form>
            </section>

            <!-- Back Button -->
            <form action="user_dashboard.html" method="post">
                <button type="submit">Back</button>
            </form>
        </div>
    </center>
</body>
</html>