<%
String msg = request.getParameter("msg");
String error = request.getParameter("error");
%>

<% if(msg != null){ %>
<div class="alert alert-success alert-dismissible fade show m-3">
    <%= msg %>
    <button class="btn-close" data-bs-dismiss="alert"></button>
</div>
<% } %>

<% if(error != null){ %>
<div class="alert alert-danger alert-dismissible fade show m-3">
    <%= error %>
    <button class="btn-close" data-bs-dismiss="alert"></button>
</div>
<% } %>

<script>
setTimeout(function () {
    let alerts = document.querySelectorAll('.alert');
    alerts.forEach(function(alert) {
        alert.classList.remove('show');
        alert.classList.add('fade');
        setTimeout(() => alert.remove(), 500);
    });
}, 3000);
</script>