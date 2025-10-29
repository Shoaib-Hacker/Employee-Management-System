<%@ page import="java.util.List"%>
<%@ page import="com.ems.model.Employee"%>
<%
    String adminUser = (String) session.getAttribute("adminUser");
    if (adminUser == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee List - EMS</title>
<style>
body {
	background: #f5f7fb;
	font-family: 'Poppins', sans-serif;
	margin: 0;
	padding: 0;
}

.container {
	max-width: 1000px;
	margin: 60px auto;
	background: white;
	padding: 30px 40px;
	border-radius: 12px;
	box-shadow: 0 6px 20px rgba(0, 0, 0, 0.1);
}

h2 {
	text-align: center;
	color: #1e3c72;
	margin-bottom: 30px;
}

table {
	width: 100%;
	border-collapse: collapse;
}

th, td {
	border-bottom: 1px solid #ddd;
	padding: 12px 15px;
	text-align: center;
}

th {
	background: #1e3c72;
	color: white;
}

tr:hover {
	background: #f1f5ff;
}

.btn {
	background: #1e3c72;
	color: white;
	border: none;
	padding: 8px 12px;
	border-radius: 5px;
	cursor: pointer;
	text-decoration: none;
}

.btn:hover {
	background: #2a5298;
}

.no-data {
	text-align: center;
	color: gray;
	font-size: 18px;
	margin-top: 20px;
}

.topbar {
	text-align: right;
	margin-bottom: 15px;
}

.topbar a {
	text-decoration: none;
	color: white;
	background: #1e3c72;
	padding: 10px 15px;
	border-radius: 5px;
}

.topbar a:hover {
	background: #2a5298;
}
</style>
</head>
<body>

	<div class="container">
		<div class="topbar">
			<a href="addEmployee.jsp"> Add Employee</a>
		</div>

		<h2>Employee List</h2>

		<%
		List<Employee> list = (List<Employee>) request.getAttribute("employeeList");
		if (list == null || list.isEmpty()) {
		%>
		<p class="no-data">No employees found.</p>
		<%
		} else {
		%>
		<table>
			<thead>
				<tr>
					<th>ID</th>
					<th>Name</th>
					<th>Email</th>
					<th>Department</th>
					<th>Salary</th>
					<th>Actions</th>
				</tr>
			</thead>
			<tbody>
				<%
				for (Employee e : list) {
				%>
				<tr>
					<td><%=e.getId()%></td>
					<td><%=e.getName()%></td>
					<td><%=e.getEmail()%></td>
					<td><%=e.getDepartment()%></td>
					<td><%=e.getSallary()%></td>

					<td><a href="editEmployee.jsp?id=<%=e.getId()%>" class="btn">Edit</a>
						<a href="DeleteEmployeeServlet?id=<%=e.getId()%>" class="btn"
						style="background: crimson;"
						onclick="return confirm('Are you sure you want to delete this employee?');">Delete</a>
					</td>

				</tr>
				<%
				}
				%>
			</tbody>
		</table>
		<%
		}
		%>
	</div>

</body>
</html>
