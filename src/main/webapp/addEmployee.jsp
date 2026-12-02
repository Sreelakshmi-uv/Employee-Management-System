<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Add Employee</title>
<style>
body {
	margin: 0;
	font-family: Arial, sans-serif;
	background: linear-gradient(135deg, #667eea, #764ba2);
	min-height: 100vh;
	display: flex;
	justify-content: center;
	align-items: center;
}

.card {
	width: 400px;
	background: white;
	padding: 30px;
	border-radius: 12px;
	box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
}

h1 {
	text-align: center;
}

label {
	display: block;
	margin-top: 15px;
	margin-bottom: 5px;
	font-weight: bold;
}

input {
	width: 100%;
	padding: 12px;
	box-sizing: border-box;
	border: 1px solid #ccc;
	border-radius: 6px;
}

button {
	width: 100%;
	padding: 12px;
	margin-top: 25px;
	border: none;
	border-radius: 6px;
	background: #667eea;
	color: white;
	font-size: 16px;
	cursor: pointer;
}

.back {
	display: block;
	text-align: center;
	margin-top: 15px;
	text-decoration: none;
	color: #667eea;
}
</style>
</head>
<body>
	<div class="card">
		<h1>Add Employee</h1>
		<!--  Send data to AddEmployeeServlet -->
		<form action="AddEmployeeServlet" method="post">
			<label>Employee Name</label>
			<input type="text" name="empName" required>
			<label>Department</label>
			<input type="text" name="empDept" required>
			<label>Salary</label>
			<input type="number" name="empSalary" required>
			<button type="submit">Add Employee</button>	
		</form>
		<a href="home.jsp" class="back">Back</a>
	</div>
</body>
</html>