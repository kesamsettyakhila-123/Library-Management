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

<h2>Update Library Transaction</h2>

<form method="post">

Library ID:
<input type="number" name="library_id" required><br><br>

Book ID:
<input type="number" name="book_id" required><br><br>

Book Title:
<input type="text" name="book_title" required><br><br>

Member ID:
<input type="number" name="member_id" required><br><br>

Member Name:
<input type="text" name="member_name" required><br><br>

Issue Date:
<input type="date" name="issue_date" required><br><br>

Due Date:
<input type="date" name="due_date" required><br><br>

Return Status:
<select name="return_status">
    <option value="Returned">Returned</option>
    <option value="Not Returned">Not Returned</option>
</select>

<br><br>

<input type="submit" value="Update">

</form>

<%
if(request.getMethod().equalsIgnoreCase("POST")) {

    try {

        int lid = Integer.parseInt(request.getParameter("library_id"));
        int bid = Integer.parseInt(request.getParameter("book_id"));

        String title = request.getParameter("book_title");

        int mid = Integer.parseInt(request.getParameter("member_id"));

        String name = request.getParameter("member_name");

        Date issue = Date.valueOf(request.getParameter("issue_date"));

        Date due = Date.valueOf(request.getParameter("due_date"));

        String status = request.getParameter("return_status");

        Connection con = DBConnection.getConnection();

        PreparedStatement ps = con.prepareStatement(
        "UPDATE LIBRARY_DETAILS SET book_id=?, book_title=?, member_id=?, member_name=?, issue_date=?, due_date=?, return_status=? WHERE library_id=?");

        ps.setInt(1, bid);
        ps.setString(2, title);
        ps.setInt(3, mid);
        ps.setString(4, name);
        ps.setDate(5, issue);
        ps.setDate(6, due);
        ps.setString(7, status);
        ps.setInt(8, lid);

        int i = ps.executeUpdate();

        if(i > 0) {
            out.println("<h3>Record Updated Successfully!</h3>");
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