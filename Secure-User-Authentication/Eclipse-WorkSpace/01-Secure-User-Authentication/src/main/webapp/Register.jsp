<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Register | SecureAuth</title>

<!-- Bootstrap 5 CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Bootstrap Icons -->
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">


<style>

/* Global */
* {
	box-sizing: border-box;
}

body {
	min-height: 100vh;
	margin: 0;
	display: flex;
	align-items: center;
	justify-content: center;
	font-family: "Segoe UI", Arial, sans-serif;
	/* SecureAuth Theme */
	background: linear-gradient(135deg, #160b2e, #2d1765, #1d4ed8);
	padding: 30px 15px;
}

/* Main Authentication Card */
.register-card {
	width: 100%;
	max-width: 500px;
	background: #ffffff;
	border: none;
	border-radius: 20px;
	padding: 40px;
	box-shadow: 0 20px 50px rgba(0, 0, 0, 0.35);
	animation: fadeIn 0.6s ease-in-out;
}

/* Logo / Icon */
.logo-icon {
	width: 65px;
	height: 65px;
	margin: 0 auto 20px;
	display: flex;
	align-items: center;
	justify-content: center;
	border-radius: 50%;
	background: linear-gradient(135deg, #6d28d9, #2563eb);
	color: white;
	font-size: 28px;
	box-shadow: 0 8px 20px rgba(37, 99, 235, 0.35);
}

/*  Headings */
.register-title {
	color: #1e1b4b;
	font-size: 30px;
	font-weight: 700;
	margin-bottom: 8px;
}

.register-subtitle {
	color: #6b7280;
	font-size: 15px;
	margin-bottom: 30px;
}

/*  Form Labels */
.form-label {
	color: #374151;
	font-size: 14px;
	font-weight: 600;
	margin-bottom: 8px;
}

/*   Input Fields */
.form-control, .form-select {
	height: 50px;
	border: 1px solid #d1d5db;
	border-radius: 10px;
	padding: 10px 15px;
	font-size: 15px;
	transition: all 0.3s ease;
}

.form-control:focus, .form-select:focus {
	border-color: #6366f1;
	box-shadow: 0 0 0 4px rgba(99, 102, 241, 0.15);
}

/* Error Message */
.error-message {
	display: none;
	color: #dc2626;
	background-color: #fef2f2;
	border: 1px solid #fecaca;
	border-radius: 8px;
	padding: 10px 12px;
	font-size: 14px;
}

/* Create Account Button */
.btn-custom {
	height: 50px;
	border: none;
	border-radius: 10px;
	background: linear-gradient(135deg, #6d28d9, #2563eb);
	color: white;
	font-size: 16px;
	font-weight: 600;
	transition: all 0.3s ease;
	box-shadow: 0 6px 15px rgba(37, 99, 235, 0.25);
}

.btn-custom:hover {
	color: white;
	transform: translateY(-2px);
	box-shadow: 0 10px 20px rgba(37, 99, 235, 0.35);
}

/*   Login Link */
.login-text {
	color: #6b7280;
	font-size: 14px;
	margin-top: 25px;
	margin-bottom: 0;
}

.login-link {
	color: #4f46e5;
	font-weight: 600;
	text-decoration: none;
}

.login-link:hover {
	color: #2563eb;
	text-decoration: underline;
}

@
keyframes fadeIn {from { opacity:0;
	transform: translateY(20px);
}

to {
	opacity: 1;
	transform: translateY(0);
}

}

@media ( max-width : 576px) {
	.register-card {
		padding: 30px 22px;
		border-radius: 16px;
	}
	.register-title {
		font-size: 26px;
	}
}
</style>

</head>


<body>

	<div class="register-card">


		<!-- SecureAuth Icon -->

		<div class="logo-icon">

			<i class="bi bi-shield-lock-fill"></i>

		</div>


		<!-- Heading -->

		<div class="text-center">

			<h1 class="register-title">Create Your Account</h1>

			<p class="register-subtitle">Sign up to get started with
				SecureAuth</p>

		</div>

		<h6 class="text-center text-danger">${errorMsg}</h6>

		<!-- Error Message -->
		<div id="errorMsg" class="error-message mb-3"></div>


		<!-- Registration Form -->

		<form action="./register" method="POST"
			onsubmit="return validateForm()">


			<!-- Full Name -->

			<div class="mb-3">

				<label for="name" class="form-label"> Full Name </label> <input
					type="text" name="name" id="name" class="form-control"
					placeholder="Enter your full name">

			</div>


			<!-- Email -->

			<div class="mb-3">

				<label for="email" class="form-label"> Email Address </label> <input
					type="text" name="email" id="email" class="form-control"
					placeholder="Enter your email">

			</div>


			<!-- Password -->

			<div class="mb-3">

				<label for="password" class="form-label"> Password </label> <input
					type="password" name="pwd" id="password" class="form-control"
					placeholder="Enter your password">

			</div>


			<!-- Role -->

			<div class="mb-4">

				<label class="form-label"> Role </label> <select name="role"
					class="form-select">

					<option value="user">User</option>

					<option value="Moderator">Moderator</option>

				</select>

			</div>


			<!-- Create Account Button -->

			<button type="submit" class="btn btn-custom w-100">

				<i class="bi bi-person-plus-fill me-2"></i> Create Account

			</button>


		</form>


		<!-- Login Link -->

		<p class="text-center login-text">

			Already have an account? <a href="Login.jsp">Login</a>

		</p>


	</div>



	<!-- ==============================
     JavaScript Validation
============================== -->

	<script>
		function validateForm() {

			let name = document.getElementById("name").value.trim();
			let email = document.getElementById("email").value.trim();
			let password = document.getElementById("password").value.trim();

			let errorMsg = document.getElementById("errorMsg");

			if (name === "" || email === "" || password === "") {

				errorMsg.innerHTML = "All fields are required!";
				errorMsg.style.display = "block";

				return false;
			}

			if (password.length < 6) {

				errorMsg.innerHTML = "Password must be at least 6 characters!";

				errorMsg.style.display = "block";

				return false;
			}

			errorMsg.innerHTML = "";
			errorMsg.style.display = "none";

			return true;
		}
	</script>


</body>
</html>