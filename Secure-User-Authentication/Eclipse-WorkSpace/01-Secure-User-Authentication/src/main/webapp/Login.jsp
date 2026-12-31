<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Login | SecureAuth</title>

<!-- Bootstrap -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Bootstrap Icons -->
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	min-height: 100vh;
	display: flex;
	justify-content: center;
	align-items: center;
	font-family: "Segoe UI", sans-serif;
	background: linear-gradient(135deg, #160b2e, #2d1765, #1d4ed8);
	padding: 20px;
}

.login-card {
	width: 100%;
	max-width: 450px;
	background: #fff;
	border-radius: 20px;
	padding: 40px;
	box-shadow: 0 20px 45px rgba(0, 0, 0, .35);
}

.logo {
	width: 70px;
	height: 70px;
	margin: auto;
	border-radius: 50%;
	display: flex;
	align-items: center;
	justify-content: center;
	background: linear-gradient(135deg, #6d28d9, #2563eb);
	color: white;
	font-size: 30px;
	margin-bottom: 20px;
}

.title {
	text-align: center;
	color: #1e1b4b;
	font-weight: bold;
}

.subtitle {
	text-align: center;
	color: #6b7280;
	margin-bottom: 30px;
}

.form-label {
	font-weight: 600;
	color: #374151;
}

.form-control {
	height: 50px;
	border-radius: 10px;
}

.form-control:focus {
	border-color: #6366f1;
	box-shadow: 0 0 0 4px rgba(99, 102, 241, .15);
}

.btn-login {
	width: 100%;
	height: 50px;
	border: none;
	border-radius: 10px;
	font-weight: 600;
	color: white;
	background: linear-gradient(135deg, #6d28d9, #2563eb);
	transition: .3s;
}

.btn-login:hover {
	transform: translateY(-2px);
	color: white;
}

.error-message {
	display: block;
	color: #dc2626;
	background: #fef2f2;
	border: 1px solid #fecaca;
	border-radius: 8px;
	padding: 10px;
	text-align: center;
	margin-bottom: 20px;
}

.error-message:empty {
	display: none;
}

.register-link {
	text-align: center;
	margin-top: 20px;
	color: #6b7280;
}

.register-link a {
	text-decoration: none;
	font-weight: 600;
	color: #4f46e5;
}

.register-link a:hover {
	text-decoration: underline;
}
</style>

</head>

<body>

	<div class="login-card">

		<div class="logo">
			<i class="bi bi-shield-lock-fill"></i>
		</div>

		<h1 class="title">Welcome Back!</h1>

		<p class="subtitle">Login to access your SecureAuth account</p>

		<div class="error-message">${errorMsg}</div>

		<form action="./LoginServlet" method="POST">

			<div class="mb-3">

				<label class="form-label"> Email Address </label> <input type="text"
					name="email" class="form-control" placeholder="Enter your email"
					required>

			</div>

			<div class="mb-4">

				<label class="form-label"> Password </label> <input type="password"
					name="pwd" class="form-control" placeholder="Enter your password"
					required>

			</div>

			<button type="submit" class="btn btn-login">

				<i class="bi bi-box-arrow-in-right me-2"></i> Login

			</button>

		</form>

		<div class="register-link">

			Don't have an account? <a href="Register.jsp"> Create Account </a>

		</div>

	</div>

</body>
</html>