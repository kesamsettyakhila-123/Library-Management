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

<h2>Search Library Transaction</h2>

<form method="post">

Library ID:
<input type="number" name="library_id" required>

<input type="submit" value="Search">

</form>

<%
if(request.getMethod().equalsIgnoreCase("POST")) {

    try {

        int id = Integer.parseInt(request.getParameter("library_id"));

        Connection con = DBConnection.getConnection();

        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM LIBRARY_DETAILS WHERE library_id=?"
        );

        ps.setInt(1, id);

        ResultSet rs = ps.executeQuery();

        if(rs.next()) {

            out.println("<h3>Library Transaction Details</h3>");

            out.println("Library ID: " + rs.getInt("library_id") + "<br>");
            out.println("Book ID: " + rs.getInt("book_id") + "<br>");
            out.println("Book Title: " + rs.getString("book_title") + "<br>");
            out.println("Member ID: " + rs.getInt("member_id") + "<br>");
            out.println("Member Name: " + rs.getString("member_name") + "<br>");
            out.println("Issue Date: " + rs.getDate("issue_date") + "<br>");
            out.println("Due Date: " + rs.getDate("due_date") + "<br>");
            out.println("Return Status: " + rs.getString("return_status"));

        } else {
            out.println("Record Not Found");
        }

        con.close();

    } catch(Exception e) {
        out.println(e);
    }
}
%>

<br><br>
<a href="dashboard.jsp">Back</a>

</body>
</html>