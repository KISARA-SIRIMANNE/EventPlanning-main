package Controller;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
	
	 private static DBConnection instance;
	 
	 private static Connection connection;
	 
	    
	 //database details
	 private final String url = "jdbc:mysql://localhost:3306/eventplanner";
	 private final String user = "root";
	 private final String pass = "0000";
	 

	 //private constructor 
	 private DBConnection() throws ClassNotFoundException, SQLException {
		 
		 Class.forName("com.mysql.jdbc.Driver");
	     connection = DriverManager.getConnection(url, user, pass);
	 }
	 

	 //provide access to the singleton instance
	 public static DBConnection getInstance() throws ClassNotFoundException, SQLException {
		 
	     if (instance == null) {
	    	 
	         instance = new DBConnection();
	     }
	     
	     return instance;
	        
	 }

	 
	 //method to get the connection object
	 public Connection getConnection() throws ClassNotFoundException, SQLException {
	    	
	     return connection;
	 }
}