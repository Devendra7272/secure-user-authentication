<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.sua.entites.User"%>

<%
User user = (User) request.getAttribute("userObj");

if (user == null) {
	response.sendRedirect("Login.jsp");
	return;
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Home | SecureAuth</title>

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>
body {
	min-height: 100vh;
	background: linear-gradient(135deg, #160b2e, #2d1765, #1d4ed8);
	font-family: "Segoe UI", sans-serif;
	display: flex;
	justify-content: center;
	align-items: center;
	padding: 30px;
}

.card {
	width: 100%;
	max-width: 650px;
	border: none;
	border-radius: 22px;
	overflow: hidden;
	box-shadow: 0 20px 50px rgba(0, 0, 0, .35);
}

.card-header {
	background: linear-gradient(135deg, #6d28d9, #2563eb);
	color: white;
	padding: 18px 25px;
}

.card-body {
	padding: 35px;
}

.avatar {
	width: 90px;
	height: 90px;
	border-radius: 50%;
	background: linear-gradient(135deg, #6d28d9, #2563eb);
	color: white;
	display: flex;
	justify-content: center;
	align-items: center;
	font-size: 40px;
	margin: auto;
	margin-bottom: 25px;
}

.info-box {
	background: #f8fafc;
	border-radius: 12px;
	padding: 15px 20px;
	margin-top: 15px;
	border-left: 5px solid #2563eb;
}

.info-box strong {
	color: #1e1b4b;
}

.btn-logout {
	background: #dc3545;
	color: white;
}

.btn-logout:hover {
	background: #bb2d3b;
	color: white;
}

.success {
	color: #198754;
	font-weight: 600;
}
</style>

</head>

<body>

	<div class="card">

		<div
			class="card-header d-flex justify-content-between align-items-center">

			<h4 class="mb-0">
				<i class="bi bi-shield-lock-fill"></i> SecureAuth
			</h4>

			<a href="#" class="btn btn-logout btn-sm" onclick="return logout()">
				<i class="bi bi-box-arrow-right"></i> Logout
			</a>

		</div>

		<div class="card-body text-center">

			<div class="avatar">

				<i class="bi bi-person-fill"></i>

			</div>

			<h2>
				Welcome,
				<%=user.getFull_name()%>
				👋
			</h2>

			<p class="success">You have successfully logged in.</p>

			<hr>

			<div class="info-box text-start">

				<p>
					<strong> <i class="bi bi-envelope-fill"></i> Email :
					</strong>

					<%=user.getEmail()%>

				</p>

			</div>

			<div class="info-box text-start">

				<p>
					<strong> <i class="bi bi-person-badge-fill"></i> Role :
					</strong>

					<%=user.getRole()%>

				</p>

			</div>

			<div class="mt-4">

				<button class="btn btn-primary">

					<i class="bi bi-house-door-fill"></i> Dashboard

				</button>

				<button class="btn btn-success">

					<i class="bi bi-person-circle"></i> Profile

				</button>

				<button class="btn btn-warning text-white">

					<i class="bi bi-gear-fill"></i> Settings

				</button>

			</div>

		</div>

	</div>

	<script>
		function logout() {

			if (confirm("Do you really want to logout?")) 
			{

				window.location.href = "Login.jsp";

			}

			return false;

		}
	</script>

</body>

</html>