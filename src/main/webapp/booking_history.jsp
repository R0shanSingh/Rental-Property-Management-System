<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<%
if(session.getAttribute("user_id") == null){
    response.sendRedirect("index.jsp");
}
%>
<jsp:include page="alert.jsp" />
<!DOCTYPE html>
<html>
<head>
<title>Booking History - RentEase</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    background: #f8fafc;
    font-family: 'Segoe UI';
}
.card {
    border-radius: 15px;
    box-shadow: 0px 5px 15px rgba(0,0,0,0.05);
}
</style>

</head>

<body>

<div class="container mt-4">
<a href="user_dashboard.jsp" class="btn btn-secondary mb-3">
    Back to Dashboard
</a>
    <h3>My Bookings</h3>

    <div class="row mt-3">

<%
Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement(
    "SELECT b.*, p.title, p.location, p.rent, p.rent_type, p.image " +
    "FROM bookings b " +
    "JOIN properties p ON b.property_id = p.id " +
    "WHERE b.user_id=?"
);

ps.setInt(1, (int)session.getAttribute("user_id"));

ResultSet rs = ps.executeQuery();

while(rs.next()) {
%>

        <div class="col-md-4 mb-4">
            <div class="card p-3">

                <img src="images/<%= rs.getString("image") %>" 
                     style="width:100%; height:180px; object-fit:cover; border-radius:10px;">

                <h5 class="mt-2"><%= rs.getString("title") %></h5>

                <p><%= rs.getString("location") %></p>

                <p>Rs.<%= rs.getDouble("rent") %> / <%= rs.getString("rent_type") %></p>

                <p>Status: <%= rs.getString("duration") %></p>

                <p>Date: <%= rs.getString("booking_date") %></p>

                <%
                String status = rs.getString("status");
                %>

                <p>Status: <%= status %></p>

                <% if(status.equals("Active")) { %>

                <form action="EndAgreementServlet" method="post">
                    <input type="hidden" name="property_id" value="<%= rs.getInt("property_id") %>">
                    <button class="btn btn-danger w-100">
                        End Agreement
                    </button>
                </form>

                <% } else { %>

                <button class="btn btn-success w-100" disabled>
                    Agreement Ended
                </button>

                <% } %>

            </div>
        </div>

<%
}
%>

    </div>

</div>

</body>
</html>