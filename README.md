# 🧑‍💼 Employee Management System (EMS)

The **Employee Management System** is a web-based application developed using **Java Servlets**, **JSP (JavaServer Pages)**, and **JDBC** to manage employee data efficiently within an organization.  
It allows administrators to perform **CRUD (Create, Read, Update, Delete)** operations on employee records through a user-friendly web interface.

---

## 🚀 Features

- 👤 Add new employees  
- 📋 View all employees  
- ✏️ Update employee details  
- ❌ Delete employees  
- 💾 Database integration using MySQL and JDBC  
- 🌐 Web interface built with JSP and Servlets  
- 🧱 Maven-based project for easy dependency management  

---

## 🧰 Tech Stack

| Layer | Technology Used |
|-------|------------------|
| Frontend | HTML, CSS, JSP |
| Backend | Java Servlets (Jakarta EE) |
| Database | MySQL |
| Build Tool | Maven |
| Server | Apache Tomcat 10+ |
| IDE | Eclipse IDE for Enterprise Java Developers |

---

## 🗂️ Project Structure

```plaintext
EmployeeManagementSystem/
│
├── pom.xml
├── README.md
│
├── src/
│   └── main/
│       ├── java/
│       │   └── com/example/ems/
│       │       ├── model/
│       │       │   └── Employee.java
│       │       ├   |
│       │       │   └── Admin.java
│       │       ├── servlet/
│       │       │   ├── AddEmployeeServlet.java
│       │       │   ├── UpdateEmployeeServlet.java
│       │       │   ├── DeleteEmployeeServlet.java
│       │       │   └── EmployeeListServlet.java
│       │       └── util/
│       │           └── JDBConnectivitiUtil.java
│       │
│       └── webapp/
│           ├── index.jsp
│           ├── add-employee.jsp
│           ├── update-employee.jsp
│           ├── list-employees.jsp
│           ├── META-INF/
│           └── WEB-INF/
│               └── web.xml
│
└── target/        ← Generated build files

---

## 🧩 Database Configuration

1. Open **MySQL Workbench** or Command Line.
2. Create the database:
   ```sql
   CREATE DATABASE employee_db;
   USE employee_db;
   
CREATE TABLE employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    department VARCHAR(100),
    salary DOUBLE
);


⚙️ Setup Instructions (Eclipse + Tomcat)

Clone the repository:

git clone https://github.com/Shoaib-Hacker/Employee-Management-System.git


Open in Eclipse IDE

Configure Apache Tomcat:

Go to Window → Preferences → Server → Runtime Environments

Add Apache Tomcat v10 (or higher)

Update Maven dependencies:

Right-click on project → Maven → Update Project → Check "Force Update"


Run the Project:

Right-click project → Run As → Run on Server

Open in browser:

http://localhost:8080/EmployeeManagementSystem/

🧠 Future Enhancements


📊 Employee performance tracking

📁 Export employee data to Excel/PDF

🌍 REST API integration (Spring Boot version)

👨‍💻 Author

Soyab Pinjari
📧 soyabsp.a03@gmail.com
💼 MCA Graduate | Java Full Stack Developer

📝 License

This project is open source and available under the MIT License.
