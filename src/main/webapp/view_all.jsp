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

<h2>All Library Records</h2>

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
try {

    Connection con = DBConnection.getConnection();

    Statement st = con.createStatement();

    ResultSet rs = st.executeQuery(
        "SELECT * FROM LIBRARY_DETAILS ORDER BY library_id"
    );

    while(rs.next()) {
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

    con.close();

} catch(Exception e) {
    out.println(e);
}
%>

</table>

<br>
<a href="dashboard.jsp">Back to Dashboard</a>

</body>
</html>