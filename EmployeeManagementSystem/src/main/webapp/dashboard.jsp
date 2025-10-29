<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%
    String adminUser = (String) session.getAttribute("adminUser");
    if (adminUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
    
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard - Employee Management System</title>
    <link rel="stylesheet" href="css/dashboard.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">
</head>
<body>

    <!-- Navbar -->
    <header class="topbar">
        <div class="logo">EMS Dashboard</div>
        <div class="user-info">
            <span>Welcome, Admin</span>
            <a href="LogoutServlet" class="logout-btn">Logout</a>
        </div>
    </header>

    <!-- Sidebar -->
    <aside class="sidebar">
        <ul>
            <li><a href="dashboard.jsp" class="active">🏠 Dashboard</a></li>
            <li><a href="EmployeeListServlet">👩‍💼 Employees</a></li>
            <li><a href="addEmployee.jsp">➕ Add Employee</a></li>
            <li><a href="#">📅 Attendance</a></li>
            <li><a href="#">💰 Salary</a></li>
            <li><a href="#">📊 Reports</a></li>
        </ul>
    </aside>

    <!-- Main Content -->
    <main class="main-content">
        <h2>Dashboard Overview</h2>

        <div class="cards">
            <div class="card">
                <h3>Total Employees</h3>
                <p>120</p>
            </div>
            <div class="card">
                <h3>Departments</h3>
                <p>5</p>
            </div>
            <div class="card">
                <h3>Present Today</h3>
                <p>112</p>
            </div>
            <div class="card">
                <h3>Pending Leaves</h3>
                <p>8</p>
            </div>
        </div>

        <section class="recent">
            <h3>Recent Employee Activity</h3>
            <table>
                <thead>
                    <tr>
                        <th>Employee ID</th>
                        <th>Name</th>
                        <th>Department</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>EMP001</td>
                        <td>Rahul Sharma</td>
                        <td>IT</td>
                        <td>Present</td>
                    </tr>
                    <tr>
                        <td>EMP002</td>
                        <td>Priya Singh</td>
                        <td>HR</td>
                        <td>On Leave</td>
                    </tr>
                    <tr>
                        <td>EMP003</td>
                        <td>Amit Kumar</td>
                        <td>Finance</td>
                        <td>Present</td>
                    </tr>
                </tbody>
            </table>
        </section>
    </main>

</body>
</html>
