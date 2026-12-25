<%@ page import="java.sql.*" %>
<%@ page import="com.library.DBConnection" %>

<%
if(session.getAttribute("admin") == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>

<html>
<body>

<h2>Delete Library Transaction</h2>

<form method="post">

Enter Library ID:

<input type="number" name="library_id" required>

<br><br>

<input type="submit" value="Delete">

</form>

<%
if(request.getMethod().equalsIgnoreCase("POST")) {

    try {

        int id = Integer.parseInt(request.getParameter("library_id"));

        Connection con = DBConnection.getConnection();

        PreparedStatement ps = con.prepareStatement(
            "DELETE FROM LIBRARY_DETAILS WHERE library_id=?"
        );

        ps.setInt(1, id);

        int i = ps.executeUpdate();

        if(i > 0) {
            out.println("<h3>Record Deleted Successfully!</h3>");
        } else {
            out.println("<h3>Library ID Not Found</h3>");
        }

        con.close();

    } catch(Exception e) {
        out.println(e);
    }
}
%>

<br>
<a href="dashboard.jsp">Back</a>

</body>
</html>