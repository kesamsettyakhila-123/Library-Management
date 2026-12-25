<%@ page import="java.sql.*" %>
<%@ page import="com.library.DBConnection" %>

<%
if(session.getAttribute("admin") == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>

<html>
<head>
<title>Add Library Details</title>
</head>
<body>

<h2>Add Library Details</h2>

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

<input type="submit" value="Add Record">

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
        "INSERT INTO LIBRARY_DETAILS VALUES(?,?,?,?,?,?,?,?)");

        ps.setInt(1, lid);
        ps.setInt(2, bid);
        ps.setString(3, title);
        ps.setInt(4, mid);
        ps.setString(5, name);
        ps.setDate(6, issue);
        ps.setDate(7, due);
        ps.setString(8, status);

        int i = ps.executeUpdate();

        if(i > 0) {
            out.println("<h3>Record Inserted Successfully!</h3>");
        }

        con.close();

    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    }
}
%>

<br>
<a href="dashboard.jsp">Back to Dashboard</a>

</body>
</html>