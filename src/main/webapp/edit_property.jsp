<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<%
int id = Integer.parseInt(request.getParameter("id"));

Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement("SELECT * FROM properties WHERE id=?");
ps.setInt(1, id);

ResultSet rs = ps.executeQuery();
rs.next();
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Property</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="p-4">

<div class="container">

    <a href="user_dashboard.jsp" class="btn btn-secondary mb-3">
    Back to Dashboard
    </a>
<h3>Edit Property</h3>

<form action="UpdatePropertyServlet" method="post">

    <input type="hidden" name="id" value="<%= id %>">

    <input type="text" name="title" class="form-control mb-2"
           value="<%= rs.getString("title") %>">

    <input type="text" name="location" class="form-control mb-2"
           value="<%= rs.getString("location") %>">

    <input type="number" name="rent" class="form-control mb-2"
           value="<%= rs.getDouble("rent") %>">

    <select name="rent_type" class="form-control mb-2" required>
        <option value="Monthly" <%= rs.getString("rent_type").equals("Monthly") ? "selected" : "" %>>
            Monthly
        </option>
        <option value="Yearly" <%= rs.getString("rent_type").equals("Yearly") ? "selected" : "" %>>
            Yearly
        </option>
    </select>


    <select name="available" class="form-control mb-2" required>
        <option value="Yes" <%= rs.getString("available").equals("Yes") ? "selected" : "" %>>
            Available
        </option>
        <option value="No" <%= rs.getString("available").equals("No") ? "selected" : "" %>>
            Not Available
        </option>
    </select>

    <button class="btn btn-success w-100">Update Property</button>

</form>

</div>

</body>
</html>