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

<h2>Search Library Records</h2>

<form method="post">

Search By:

<select name="type">
    <option value="book_title">Book Title</option>
    <option value="member_id">Member ID</option>
    <option value="return_status">Return Status</option>
</select>

<br><br>

Enter Value:
<input type="text" name="value" required>

<input type="submit" value="Search">

</form>

<table border="1" cellpadding="8">

<tr>
<th>Library ID</th>
<th>Book ID</th>
<th>Book Title</th>
<th>Member ID</th>
<th>Member Name</th>
<th>Issue Date</th>
<th>Due Date</th>
<th>Return Status</th>
</tr>

<%
if(request.getMethod().equalsIgnoreCase("POST")) {

    try {

        String type = request.getParameter("type");
        String value = request.getParameter("value");

        String column = "";

        if(type.equals("book_title")) {
            column = "book_title";
        }
        else if(type.equals("member_id")) {
            column = "member_id";
        }
        else if(type.equals("return_status")) {
            column = "return_status";
        }

        Connection con = DBConnection.getConnection();

        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM LIBRARY_DETAILS WHERE " + column + " LIKE ?"
        );

        ps.setString(1, "%" + value + "%");

        ResultSet rs = ps.executeQuery();

        boolean found = false;

        while(rs.next()) {

            found = true;
%>

<tr>
<td><%=rs.getInt("library_id")%></td>
<td><%=rs.getInt("book_id")%></td>
<td><%=rs.getString("book_title")%></td>
<td><%=rs.getInt("member_id")%></td>
<td><%=rs.getString("member_name")%></td>
<td><%=rs.getDate("issue_date")%></td>
<td><%=rs.getDate("due_date")%></td>
<td><%=rs.getString("return_status")%></td>
</tr>

<%
        }

        if(!found) {
            out.println("<h3>No Records Found</h3>");
        }

        con.close();

    } catch(Exception e) {
        out.println(e);
    }
}
%>

</table>

<br>
<a href="dashboard.jsp">Back</a>

</body>
</html>