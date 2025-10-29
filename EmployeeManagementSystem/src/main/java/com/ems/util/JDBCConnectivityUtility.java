package com.ems.util;

import java.sql.*;

public class JDBCConnectivityUtility {
   private static final String URL = "jdbc:mysql://localhost:3306/employee_db";
   private static final String USER_NAME = "root";
   private static final String PASSWORD = "1234";
   
   
   public static Connection getConnection() throws ClassNotFoundException, SQLException {
	   Connection con = null;
	   Class.forName("com.mysql.cj.jdbc.Driver");
	   con  = DriverManager.getConnection(URL,USER_NAME,PASSWORD);
	   return con;
   }
   
   //Cleanup
   public static void cleanUP(ResultSet rs, PreparedStatement ps, Connection con ) throws SQLException {
	   if(rs != null) {
		   rs.close();
	   }
	   if(ps != null) {
		   ps.close();
	   }
	   if(con != null) {
		   con.close();
	   }
	   
   }
   
   // If there is no select statement so Resultset is not required
   public static void cleanUP(PreparedStatement ps, Connection con ) throws SQLException {
	   
	   if(ps != null) {
		   ps.close();
	   }
	   if(con != null) {
		   con.close();
	   }
	   
   }
   
}
