<%@ page import="java.sql.*" %>
<%@ page import="com.library.DBConnection" %>

<html>
<head>
<title>Admin Login</title>
</head>
<body>

<h2>Library Management - Admin Login</h2>

<form method="post">
    Username:
    <input type="text" name="username" required><br><br>

    Password:
    <input type="password" name="password" required><br><br>

    <input type="submit" value="Login">
</form>

<%
if(request.getMethod().equalsIgnoreCase("POST")) {

    String username = request.getParameter("username");
    String password = request.getParameter("password");

    try {
        Connection con = DBConnection.getConnection();

        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM ADMIN WHERE username=? AND password=?"
        );

        ps.setString(1, username);
        ps.setString(2, password);

        ResultSet rs = ps.executeQuery();

        if(rs.next()) {

            session.setAttribute("admin", username);

            response.sendRedirect("dashboard.jsp");

        } else {
            out.println("<h3>Invalid Username or Password</h3>");
        }

        con.close();

    } catch(Exception e) {
        out.println(e);
    }
}
%>

</body>
</html>