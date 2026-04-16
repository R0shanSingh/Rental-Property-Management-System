<jsp:include page="alert.jsp" />
<!DOCTYPE html>
<html>
<head>
<title>Owner Registration - RentEase</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body {
    margin: 0;
    height: 100vh;
    background: linear-gradient(to right, #1d976c, #93f9b9);
}

/* Layout */
.main-container {
    height: 100vh;
}

/* Form Card */
.form-box {
    background: rgba(255,255,255,0.95);
    padding: 40px;
    border-radius: 20px;
    box-shadow: 0px 10px 40px rgba(0,0,0,0.2);
    width: 400px;
}

/* Image section */
.img-box {
    display: flex;
    justify-content: center;
    align-items: center;
}

/* FIXED IMAGE SIZE */
.img-box img {
    width: 70%;
    max-width: 400px;
}

/* Inputs */
input {
    border-radius: 10px !important;
    padding: 10px;
}

/* Button */
.btn-custom {
    border-radius: 10px;
    background: #5a67d8;
    border: none;
}

</style>

</head>

<body>

<div class="container-fluid">
<div class="row main-container">

    <!-- LEFT FORM -->
    <div class="col-md-6 d-flex justify-content-center align-items-center">

        <div class="form-box">

            <h2 class="mb-4 text-center">Owner Registration</h2>

            <form action="${pageContext.request.contextPath}/OwnerRegisterServlet" method="post">

                <input type="text" name="name" class="form-control mb-3" placeholder="Owner Name">

                <input type="email" name="email" class="form-control mb-3" placeholder="Email">

                <input type="password" name="password" class="form-control mb-3" placeholder="Password">

                <input type="text" name="phone" class="form-control mb-3" placeholder="Phone">

                <button type="submit" class="btn btn-custom w-100 text-white">Register</button>

            </form>

        </div>

    </div>

    <!-- RIGHT IMAGE -->
    <div class="col-md-6 img-box">

        <img src="images/register2.png" alt="register">

    </div>

</div>
</div>

</body>
</html>