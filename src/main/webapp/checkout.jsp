<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<jsp:include page="alert.jsp" />

<%
int property_id = Integer.parseInt(request.getParameter("id"));

Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement(
    "SELECT p.*, o.name AS owner_name, o.phone, o.email " +
    "FROM properties p JOIN owners o ON p.owner_id=o.id WHERE p.id=?"
);

ps.setInt(1, property_id);

ResultSet rs = ps.executeQuery();
rs.next();
%>

<!DOCTYPE html>
<html>
<head>
<title>Checkout</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="p-4">

<div class="container">

    <h3>Checkout</h3>

    <div class="card p-4">

        <h5><%= rs.getString("title") %></h5>
        <p>Location: <%= rs.getString("location") %></p>

        <p>Rent: Rs.<%= rs.getDouble("rent") %> / <%= rs.getString("rent_type") %></p>

        <p>Owner: <%= rs.getString("owner_name") %></p>
        <p>Email: <%= rs.getString("email") %></p>

<form action="payment.jsp" method="post">

    <input type="hidden" name="property_id" value="<%= property_id %>">
    <input type="hidden" name="amount" value="<%= rs.getDouble("rent") %>">

    <!-- Duration -->
    <select name="duration" class="form-control mb-3" required>
        <option value="">Select Duration</option>
        <option value="1 Month">1 Month</option>
        <option value="3 Months">3 Months</option>
        <option value="6 Months">6 Months</option>
        <option value="1 Year">1 Year</option>
        <option value="2 Years">2 Years</option>
    </select>

    <button class="btn btn-success w-100">
        Continue to Payment
    </button>

</form>

    </div>

</div>

</body>
</html>