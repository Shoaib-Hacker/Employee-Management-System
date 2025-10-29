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
    <title>Add Employee - Employee Management System</title>
    <link rel="stylesheet" href="css/style.css">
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
            font-weight: 500;
        }

        input, select {
            width: 100%;
            padding: 10px 12px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 6px;
            outline: none;
            transition: 0.3s;
        }

        input:focus, select:focus {
            border-color: #1e3c72;
        }

        .btn {
            width: 100%;
            background: #1e3c72;
            color: white;
            padding: 12px;
            border: none;
            border-radius: 25px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn:hover {
            background: #2a5298;
        }

        .msg {
            text-align: center;
            color: green;
            font-weight: 600;
            margin-bottom: 15px;
        }

        .error {
            color: red;
        }
    </style>
</head>
<body>

    <div class="form-container">
        <h2>Add New Employee</h2>

        <% String msg = request.getParameter("msg");
           if (msg != null) {
               if (msg.equals("success")) { %>
                   <p class="msg">Employee added successfully ✅</p>
               <% } else if (msg.equals("error")) { %>
                   <p class="msg error">Error adding employee ❌</p>
               <% }
           } %>

        <form action="AddEmployeeServlet" method="post">
            <label for="name">Full Name</label>
            <input type="text" name="name" id="name" required>

            <label for="email">Email</label>
            <input type="email" name="email" id="email" required>

            <label for="department">Department</label>
            <select name="department" id="department" required>
                <option value="">-- Select Department --</option>
                <option value="HR">HR</option>
                <option value="IT">IT</option>
                <option value="Finance">Finance</option>
                <option value="Marketing">Marketing</option>
            </select>

            <label for="salary">Salary</label>
            <input type="number" step="0.01" name="salary" id="salary" required>

            <button type="submit" class="btn">Add Employee</button>
        </form>
    </div>

</body>
</html>
