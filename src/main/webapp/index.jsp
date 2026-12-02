<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Employee Management</title>
<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	height: 100vh;
	display: flex;
	justify-content: center;
	align-items: center;
	background: linear-gradient(135deg, #667eea, #764ba2);
	font-family: Arial, sans-serif;
}

.container {
	text-align: center;
	color: white;
}

h1 {
	font-size: 55px;
	margin-bottom: 40px;
	letter-spacing: 3px;
}

.arrow {
	display: inline-flex;
	justify-content: center;
	align-items: center;
	width: 70px;
	height: 70px;
	border-radius: 50%;
	background: white;
	color: #667eea;
	text-decoration: none;
	font-size: 40px;
}
</style>
</head>
<body>
	<div class="container">
		<h1>EMPLOYEE MANAGEMENT</h1>
		<a href="home.jsp" class="arrow"></a>
	</div>
</body>
</html>