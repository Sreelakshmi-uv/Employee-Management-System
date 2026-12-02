<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<style>
body {
	margin: 0;
	font-family: Arial, sans-serif;
	background: #f4f6f9;
}

.header {
	background: linear-gradient(135deg, #667eea, #764ba2);
	color: white;
	padding: 25px;
	text-align: center;
}

.container {
	width: 80%;
	margin: 50px auto;
	text-align: center;
}

.card {
	display: inline-block;
	width: 250px;
	margin: 20px;
	padding: 30px;
	background: white;
	border-radius: 12px;
	box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
}

.btn {
	display: inline-block;
	padding: 12px 25px;
	background: #667eea;
	color: white;
	text-decoration: none;
	border-radius: 6px;
}
</style>
</head>
<body>
	<div class="header">
		<h1>Employee Management</h1>
	</div>
	<div class="container">
		<div class="card">
			<h2>Add Employee</h2>
			<a href="addEmployee.jsp" class="btn">Add Employee</a>
		</div>
		
		<div class="card">
			<h2>View Employees</h2>
			<a href="ListEmployeeServlet" class="btn">View Employees</a>
		</div>
	</div>
</body>
</html>