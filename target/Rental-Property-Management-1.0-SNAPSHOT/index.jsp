
<jsp:include page="alert.jsp" />

<!DOCTYPE html>
<html>
<head>
<title></title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body {
    font-family: 'Segoe UI', sans-serif;
    background-color: #f8f9fa;
}

/* Navbar */
.navbar {
    padding: 15px 50px;
}

.logo {
    font-weight: bold;
    font-size: 22px;
    color: #20c997;
}

/* Hero Section */
.hero {
    height: 90vh;
    display: flex;
    align-items: center;
    padding: 50px;
}

.hero-text h1 {
    font-size: 60px;
    font-weight: bold;
}

.hero-text span {
    color: #20c997;
}

.hero-text p {
    margin-top: 20px;
    color: #555;
    font-size: 18px;
}

.btn-custom {
    background-color: #20c997;
    color: white;
    padding: 12px 25px;
    border-radius: 8px;
    margin-top: 20px;
}

/* Image */
.hero-img img {
    width: 100%;
    max-width: 500px;
}

.btn-outline-dark {
    border-radius: 20px;
    padding: 6px 18px;
}

.btn-success {
    border-radius: 20px;
    padding: 6px 18px;
}

</style>

</head>

<body>

<nav class="navbar navbar-expand-lg navbar-light bg-white">

  <div class="container-fluid">

    <span class="logo">RentEase</span>
    <div>
  <button class="btn btn-outline-dark me-2" data-bs-toggle="modal" data-bs-target="#loginChoiceModal">
    Login
  </button>

  <button class="btn btn-success" data-bs-toggle="modal" data-bs-target="#registerChoiceModal">
    Register
  </button>
</div>

  </div>

</nav>


<div class="container hero">

  <div class="col-md-6 hero-text">

    <h1>Welcome to <span>RentEase</span></h1>

    <p>
RentEase is a smart rental property management system designed to simplify property handling for owners 
and provide seamless booking experience for users.
</p>

    <button class="btn btn-custom">Get Started</button>

  </div>

  <div class="col-md-6 hero-img text-center">

    <img src="images/house.png" alt="house">

  </div>

</div>


<div class="modal fade" id="loginChoiceModal">
  <div class="modal-dialog">
    <div class="modal-content text-center p-4">

      <h4>Select Login Type</h4>

      <button class="btn btn-primary m-2" data-bs-toggle="modal" data-bs-target="#userLoginModal" data-bs-dismiss="modal">
        User Login
      </button>

      <button class="btn btn-success m-2" data-bs-toggle="modal" data-bs-target="#ownerLoginModal" data-bs-dismiss="modal">
        Owner Login
      </button>

    </div>
  </div>
</div>

<div class="modal fade" id="userLoginModal">
  <div class="modal-dialog">
    <div class="modal-content p-4">

      <h4>User Login</h4>

      <form action="${pageContext.request.contextPath}/UserLoginServlet" method="post">
        <input type="email" name="email" class="form-control mb-2" placeholder="Email">
        <input type="password" name="password" class="form-control mb-2" placeholder="Password">
        <button class="btn btn-primary w-100">Login</button>
      </form>

    </div>
  </div>
</div>

<div class="modal fade" id="ownerLoginModal">
  <div class="modal-dialog">
    <div class="modal-content p-4">

      <h4>Owner Login</h4>

      <form action="${pageContext.request.contextPath}/OwnerLoginServlet" method="post">
        <input type="email" name="email" class="form-control mb-2" placeholder="Email">
        <input type="password" name="password" class="form-control mb-2" placeholder="Password">
        <button class="btn btn-success w-100">Login</button>
      </form>

    </div>
  </div>
</div>

<div class="modal fade" id="registerChoiceModal">
  <div class="modal-dialog">
    <div class="modal-content text-center p-4">

      <h4>Register As</h4>

      <a href="user_register.jsp" class="btn btn-primary m-2">User</a>
      <a href="owner_register.jsp" class="btn btn-success m-2">Owner</a>

    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>