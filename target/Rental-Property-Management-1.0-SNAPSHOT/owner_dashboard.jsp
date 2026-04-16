<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<%
String ownerName = (String) session.getAttribute("owner_name");
if(ownerName == null) ownerName = "Owner";
%>

<!DOCTYPE html>
<html>
<head>
<title>Owner Dashboard - RentEase</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body {
    margin: 0;
    font-family: 'Segoe UI';
    background: #f5f7fa;
}

.sidebar {
    position: fixed;
    top: 0;
    left: 0;
    width: 220px;
    height: 100vh;
    background: #1e293b;
    color: white;
    padding: 20px;
}

.sidebar a {
    display: block;
    color: #cbd5e1;
    padding: 10px;
    text-decoration: none;
    border-radius: 8px;
    margin-bottom: 5px;
}

.sidebar a:hover {
    background: #334155;
}

.main-content {
    margin-left: 220px;
}

.topbar {
    background: white;
    padding: 15px 20px;
    box-shadow: 0px 2px 10px rgba(0,0,0,0.05);
}

.content {
    padding: 20px;
}

.card {
    border-radius: 15px;
    box-shadow: 0px 5px 15px rgba(0,0,0,0.05);
}

</style>

</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">
    <h4>RentEase</h4>
    <a href="#" class="active">Dashboard</a>
    <a href="#add">Add Property</a>
    <a href="#list">My Properties</a>
    <a href="LogoutServlet">Logout</a>
</div>

<!-- MAIN -->
<div class="main-content">
<jsp:include page="alert.jsp" />
    <div class="topbar d-flex justify-content-between">
        <h5>Owner Dashboard</h5>
        <span>Welcome, <%= ownerName %></span>
    </div>

    <div class="content">

        <!-- ADD PROPERTY -->
        <div class="card p-4 mb-4" id="add">
            <h5>Add Property</h5>

            <form action="${pageContext.request.contextPath}/AddPropertyServlet" 
                  method="post" enctype="multipart/form-data">

                <input type="text" name="title" placeholder="Title" class="form-control mb-2">

                <input type="text" name="location" placeholder="Location" class="form-control mb-2">

                <input type="number" name="rent" placeholder="Rent" class="form-control mb-2">

                <select name="rent_type" class="form-control mb-2" required>
                    <option value="" disabled selected>Select Rent Type</option>
                    <option value="Monthly">Monthly</option>
                    <option value="Yearly">Yearly</option>
                </select>

                <select name="available" class="form-control mb-2" required>
                    <option value="" disabled selected>Select Availability</option>
                    <option value="Yes">Available</option>
                    <option value="No">Not Available</option>
                </select>

                <input type="file" name="image" class="form-control mb-2">

                <button class="btn btn-success w-100">Add Property</button>
            </form>
        </div>

        <!-- PROPERTY LIST -->
        <h5 id="list">My Properties</h5>

        <div class="row">
<%
Connection con = DBConnection.getConnection();
PreparedStatement ps = con.prepareStatement(
    "SELECT * FROM properties WHERE owner_id=?"
);

ps.setInt(1, (int)session.getAttribute("owner_id"));
ResultSet rs = ps.executeQuery();

while(rs.next()) {
%>

            <div class="col-md-4 mb-4">
                <div class="card p-3">

                    <img src="images/<%= rs.getString("image") %>" 
                         style="width:100%; height:180px; object-fit:cover; border-radius:10px;">

                    <h5 class="mt-2"><%= rs.getString("title") %></h5>

                    <p><%= rs.getString("location") %></p>
                    <p>Rs.<%= rs.getDouble("rent") %></p>

                    <div class="d-flex justify-content-between">

                        <a href="edit_property.jsp?id=<%= rs.getInt("id") %>" 
                           class="btn btn-warning btn-sm">Edit</a>

                        <a href="${pageContext.request.contextPath}/DeletePropertyServlet?id=<%= rs.getInt("id") %>" 
                           class="btn btn-danger btn-sm"
                           onclick="return confirm('Delete this property?')">
                           Delete
                        </a>

                    </div>

                </div>
            </div>

<%
}
%>
        </div>

        <div class="card p-4 mt-4">
    <h5>Bookings</h5>

<%
Connection con2 = DBConnection.getConnection();

PreparedStatement ps2 = con2.prepareStatement(
    "SELECT b.*, u.name AS user_name, p.title AS property_title " +
    "FROM bookings b " +
    "JOIN users u ON b.user_id = u.id " +
    "JOIN properties p ON b.property_id = p.id " +
    "WHERE p.owner_id=?"
);

ps2.setInt(1, (int)session.getAttribute("owner_id"));

ResultSet rs2 = ps2.executeQuery();

while(rs2.next()) {
%>

    <div class="border p-3 mb-2 rounded">

        <h6><%= rs2.getString("property_title") %></h6>

        <p>User: <%= rs2.getString("user_name") %></p>

        <p>Duration: <%= rs2.getString("duration") %></p>

        <p>Date: <%= rs2.getString("booking_date") %></p>

    </div>

<%
}
%>

</div>

    </div>
</div>

</body>
</html>