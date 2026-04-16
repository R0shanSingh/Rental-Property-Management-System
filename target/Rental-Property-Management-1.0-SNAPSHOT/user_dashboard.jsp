<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>
<jsp:include page="alert.jsp" />
<%
if(session.getAttribute("user_id") == null){
    response.sendRedirect("index.jsp");
}
%>
<!DOCTYPE html>
<html>
<head>
<title>User Dashboard - RentEase</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

/* BODY */
body {
    background: #f8fafc;
    font-family: 'Segoe UI';
}

/* NAVBAR */
.navbar {
    background: white;
    box-shadow: 0px 2px 10px rgba(0,0,0,0.05);
}

/* SEARCH BAR */
.search-box {
    width: 400px;
}

/* CARD */
.property-card {
    border: none;
    border-radius: 15px;
    box-shadow: 0px 5px 15px rgba(0,0,0,0.05);
    transition: 0.3s;
}

.property-card:hover {
    transform: translateY(-5px);
}

/* BUTTON */
.btn-book {
    background: #5a67d8;
    border: none;
}

/* PROFILE */
.profile-btn {
    border-radius: 20px;
}

</style>

</head>

<body>

<nav class="navbar navbar-expand-lg px-4">

    <h4 class="me-4">RentEase</h4>

    <!-- SEARCH -->
   <form method="get" action="user_dashboard.jsp" class="d-flex mx-auto">

    <input class="form-control me-2" type="text" name="location" placeholder="Search by location">

    <button class="btn btn-outline-primary">Search</button>
    </form>
   
    <div>

        <span class="me-3">
            Welcome, <%= session.getAttribute("user_name") %>
        </span>

        <a href="booking_history.jsp" class="btn btn-outline-secondary me-2">
            Bookings
        </a>

        <a href="profile.jsp" class="btn btn-outline-primary me-2">
            Profile
        </a>

        <a href="LogoutServlet" class="btn btn-danger">
            Logout
        </a>

    </div>

</nav>

<!--PROPERTY LIST -->
<div class="container mt-4">
    <div class="row">

<%
String location = request.getParameter("location");

Connection con = DBConnection.getConnection();
PreparedStatement ps;

if(location != null && !location.trim().equals("")) {

    ps = con.prepareStatement(
    "SELECT p.*, o.name AS owner_name, o.email AS owner_email, o.phone AS owner_phone " +
    "FROM properties p JOIN owners o ON p.owner_id = o.id " +
    "WHERE p.location LIKE ? AND p.available='Yes'"
    );

    ps.setString(1, "%" + location + "%");

} else {

    ps = con.prepareStatement(
    "SELECT p.*, o.name AS owner_name, o.email AS owner_email, o.phone AS owner_phone " +
    "FROM properties p JOIN owners o ON p.owner_id = o.id AND p.available='Yes'"
    );

}

ResultSet rs = ps.executeQuery();
%>
<%
if(location != null){
%>
<h5>Results for: <%= location %></h5>
<%
}
%>
<%
while(rs.next()) {
%>
    <div class="col-md-4 mb-4">
        <div class="card p-3 shadow-sm">

            <h5><%= rs.getString("title") %></h5>
            <img src="images/<%= rs.getString("image") %>" 
     style="width:100%; height:200px; object-fit:cover;">
            <p>Location: <%= rs.getString("location") %></p>
            <p>Rent: Rs.<%= rs.getDouble("rent") %> / <%= rs.getString("rent_type")%></p>

            <p>Owner: <%= rs.getString("owner_name") %></p>
            <p><%= rs.getString("owner_phone") %></p>
            <p><%= rs.getString("owner_email") %></p>

            <p>Availability: <%= rs.getString("available") %></p>

            <a href="checkout.jsp?id=<%= rs.getInt("id") %>" class="btn btn-primary w-100">
                Book Now
            </a>

        </div>
    </div>

<%
}
%>

    </div>
</div>

</body>
</html>