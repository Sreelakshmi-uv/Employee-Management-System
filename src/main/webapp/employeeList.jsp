<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.List" %>
<%@ page import="com.mvc.model.Employee" %>   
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
	padding: 20px;
	text-align: center;
}

.container {
	width: 90%;
	max-width: 1100px;
	margin: 30px auto;
}

.top {
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.add-btn {
	padding: 10px 20px;
	background: #667eea;
	color: white;
	text-decoration: none;
	border-radius: 6px;
}

table {
	width: 100%;
	margin-top: 25px;
	border-collapse: collapse;
	background: white;
}

th, td {
	padding: 15px;
	border-bottom: 1px solid #ddd;
	text-align: center;
}

th {
	background: #667eea;
	color: white;
}

.name {
	color: #667eea;
	font-weight: bold;
	text-decoration: none;
}

.delete {
	background: #e74c3c;
	color: white;
	padding: 8px 15px;
	text-decoration: none;
	border-radius: 5px;
}

.back {
	display: inline-block;
	margin-top: 20px;
	color: #667eea;
	text-decoration: none;
}
</style>
</head>
<body>
	<div class="header">
		<h1>Employee List</h1>
	</div>
	<div class="container">
		<div class="top">
			<h2>All Employees</h2>
			<a href="addEmployee.jsp" class="add-btn">+ Add Employee</a>
		</div>
		<table>
			<tr>
				<th>ID</th>
				<th>Name</th>
				<th>Department</th>
				<th>Salary</th>
				<th>Action</th>
			</tr>
			<%
				List<Employee> employees=(List<Employee>) request.getAttribute("employees");
				if(employees!=null){
					for(Employee e:employees){
			%>
			<tr>
				<td><%= e.getEmpId() %></td>
				<td><a class="name"
					href="EditEmployeeServlet?id=<%=e.getEmpId() %>"><%=e.getEmpName() %>
				</a></td>
				<td><%=e.getEmpDept() %></td>
				<td>$ <%=e.getEmpSalary() %></td>
				<td><a class="delete"
					href="DeleteEmployeeServlet?id=<%=e.getEmpId() %>"
					onClick="return confirm('Are you sure you want to delete this employee?');">
					Delete</a></td>
			</tr>
			<%
			}
			}
			%>
			
		</table>
		<a href="home.jsp" class="back"> Back to home</a>
	</div>
</body>
</html>