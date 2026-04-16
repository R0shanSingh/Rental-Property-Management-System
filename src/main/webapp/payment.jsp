<%
int property_id = Integer.parseInt(request.getParameter("property_id"));
double amount = Double.parseDouble(request.getParameter("amount"));
String duration = request.getParameter("duration");
%>

<!DOCTYPE html>
<html>
<head>
<title>Payment</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="p-5">

<div class="container">

    <h3>Payment Gateway</h3>

    <div class="card p-4">

        <h5>Total Amount: Rs.<%= amount %></h5>

        <form action="ProcessPaymentServlet" method="post">

            <input type="hidden" name="property_id" value="<%= property_id %>">
            <input type="hidden" name="amount" value="<%= amount %>">
            <input type="hidden" name="duration" value="<%= duration %>">

            <input type="text" placeholder="Card Number" class="form-control mb-2" required>
            <input type="text" placeholder="Card Holder Name" class="form-control mb-2" required>
            <input type="text" placeholder="CVV" class="form-control mb-2" required>

            <button class="btn btn-success w-100">
                Pay Now
            </button>

        </form>

    </div>

</div>

</body>
</html>