<%@ page import="java.sql.*,com.ems.util.JDBCConnectivityUtility" %>
<%
    String adminUser = (String) session.getAttribute("adminUser");
    if (adminUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<%
    String id = request.getParameter("id");
    String name = "", email = "", department = "";
    double salary = 0;

    try (Connection conn = JDBCConnectivityUtility.getConnection();
         PreparedStatement stmt = conn.prepareStatement("SELECT * FROM employees WHERE id = ?")) {
        stmt.setInt(1, Integer.parseInt(id));
        ResultSet rs = stmt.executeQuery();
        if (rs.next()) {
            name = rs.getString("name");
            email = rs.getString("email");
            department = rs.getString("department");
            salary = rs.getDouble("salary");
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Employee</title>
    <style>
        body {
            background: #f5f7fb;
            font-family: 'Poppins', sans-serif;
        }
        .form-container {
            max-width: 600px;
            margin: 60px auto;
            background: white;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
            color: #1e3c72;
            margin-bottom: 30px;
        }
        label {
            display: block;
            margin-bottom: 8px;
            color: #333;
        }
        input, select {
            width: 100%;
            padding: 10px 12px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }
        .btn {
            width: 100%;
            background: #1e3c72;
            color: white;
            padding: 12px;
            border: none;
            border-radius: 25px;
            cursor: pointer;
        }
        .btn:hover { background: #2a5298; }
    </style>
</head>
<body>
    <div class="form-container">
        <h2>Edit Employee</h2>
        <form action="UpdateEmployeeServlet" method="post">
            <input type="hidden" name="id" value="<%= id %>">
            
            <label>Name</label>
            <input type="text" name="name" value="<%= name %>" required>
            
            <label>Email</label>
            <input type="email" name="email" value="<%= email %>" required>
            
            <label>Department</label>
            <select name="department" required>
                <option value="HR" <%= department.equals("HR") ? "selected" : "" %>>HR</option>
                <option value="IT" <%= department.equals("IT") ? "selected" : "" %>>IT</option>
                <option value="Finance" <%= department.equals("Finance") ? "selected" : "" %>>Finance</option>
                <option value="Marketing" <%= department.equals("Marketing") ? "selected" : "" %>>Marketing</option>
            </select>

            <label>Salary</label>
            <input type="number" name="salary" value="<%= salary %>" required>


            <button class="btn" type="submit">Update Employee</button>
        </form>
    </div>
</body>
</html>
