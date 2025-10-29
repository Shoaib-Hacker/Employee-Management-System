<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="jakarta.servlet.http.HttpSession" %>
<%
    HttpSession session1 = request.getSession(false);
    String adminUser = (session1 != null) ? (String) session1.getAttribute("adminUser") : null;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Management System</title>
    <link rel="stylesheet" href="css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">
</head>
<body>

    <!-- Navbar -->
    <header>
        <div class="logo">EMS</div>
        <nav>
            <ul>
              <% if (adminUser != null) { %>
                <li><a href="index.jsp" class="active">Home</a></li>
                <li><a href="EmployeeListServlet">Employees</a></li>
                <li><a href="addEmployee.jsp">Add Employee</a></li>
                <li><a href="LogoutServlet">Logout</a></li>
              <% } else { %>
                <li><a href="login.jsp">Login</a></li>
               <% } %>
            </ul>
        </nav>
    </header>

    <!-- Hero Section -->
    <section class="hero">
        <div class="hero-content">
            <h1>Welcome to <span>Employee Management System</span></h1>
            <p>Manage employee records efficiently, track performance, and streamline HR operations — all in one place.</p>
            <% if (adminUser != null) { %>
            <a href="dashboard.jsp" class="btn">Dashboard</a>
             <% } else { %>
             <a href="login.jsp" class="btn">Get Started</a>
             <% } %>
        </div>
    </section>

    <!-- Features Section -->
    <section class="features">
        <div class="feature-box">
            <h3>👩‍💼 Manage Employees</h3>
            <p>Add, update, or remove employee details easily using a user-friendly interface.</p>
        </div>
        <div class="feature-box">
            <h3>📊 Track Performance</h3>
            <p>Monitor and analyze employee performance metrics in real time.</p>
        </div>
        <div class="feature-box">
            <h3>🗂 Generate Reports</h3>
            <p>Generate and export employee reports for HR and management use.</p>
        </div>
    </section>

    <!-- Footer -->
    <footer>
        <p>© 2025 Employee Management System | Designed by <b>Soyab Pinjari</b></p>
    </footer>

</body>
</html>
