<%
    String msg = request.getParameter("msg");
    if ("updated".equals(msg)) {
%>
    <script>alert("Safety info updated successfully!");window.location.href='admin_safety.jsp';</script>
<%
    }
%>
