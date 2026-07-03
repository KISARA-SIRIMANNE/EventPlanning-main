package EventPlanningPackage;

import java.sql.Connection;
import java.sql.DriverManager;

public class db_connection {
	private static String url ="jdbc:mysql://localhost:3306/eventplanner";
	private static String username="root";
	private static String password="0000";
	private static Connection con;
	
	public static Connection getConnection() {
		try {
			Class.forName("com.mysql.jdbc.Driver");
			con = DriverManager.getConnection(url, username, password);
			
		} catch (Exception e) {
			System.out.println("Database Not Connected !");
		}
		
		return con;
	}
}
