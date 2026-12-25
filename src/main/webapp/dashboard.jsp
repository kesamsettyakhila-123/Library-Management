<%
if(session.getAttribute("admin") == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>

<html>
<head>
<title>Library Dashboard</title>
</head>
<body>

<h2>LIBRARY MANAGEMENT SYSTEM</h2>

<h3>Welcome Admin</h3>

<a href="add_library.jsp">Add Library Details</a>
<br><br>

<a href="view_by_id.jsp">View Transaction By ID</a>
<br><br>

<a href="view_all.jsp">View All Records</a>
<br><br>

<a href="search.jsp">Search Records</a>
<br><br>

<a href="update.jsp">Update Transaction</a>
<br><br>

<a href="delete.jsp">Delete Transaction</a>
<br><br>

<a href="logout.jsp">Logout</a>

</body>
</html>