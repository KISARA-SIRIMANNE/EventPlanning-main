package UserPackage;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import EventPlanningPackage.db_connection;



public class CustomerDBUtil {
	
	private static boolean isSuccess;
	private static Connection con=null;
	private static Statement stmt=null;
	private static ResultSet rs=null;
	
	
	
	//new validate part
	public static int validate(String userName,String password) {
		
		int userid;
		
		try {
			//Call DB connection
			con= db_connection.getConnection();
			stmt = con.createStatement();
			
			String sql = "select * from customer where username='"+userName+"'and password='"+password+"'";
			rs=stmt.executeQuery(sql);
							 
			
			if(rs.next()) {				
				userid = rs.getInt(1);
				
			}else {
				userid = 0;
			}			
			
		}catch(Exception e) {
			System.out.println("Database connection Error!");
			userid = 0;
			e.printStackTrace();
		}
		
		return userid;
		
	}
	


	//get valid customer details for validate[login]
	
	public static List<Customer> getCustomer(String userName,String password){
		
		ArrayList<Customer> cus = new ArrayList<>();

		try {
			//Call DB connection
			con= db_connection.getConnection();
			stmt = con.createStatement();
	
			
			//query
			String sql = "select * from customer where username='"+userName+"'and password='"+password+"'";		
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {																					
				int id = rs.getInt(1);
				String name = rs.getString(2);
				String email = rs.getString(3);
				String phone = rs.getString(4);
				String userU = rs.getString(5);
				String passU = rs.getString(6);
	
				Customer c = new Customer(id, name, email , phone , userU ,passU);								
				cus.add(c);
				
			}
		
		}catch(Exception e) {
			e.printStackTrace();
		}

		return cus;
	}
	
	//insert Customer
	
	public static boolean insertcustomer(String name , String email , String phone , String username ,String password) {		//Servelet(Controller) eke ena data tika Mekt ala gnnwa. mekdi retur krnne boolean ekak. then controller class ekt dena gnn puluwan data insert und nedda kiyala.
		
		boolean isSuccess = false;
		
		
		try {
			//Call DB connection
			
			con= db_connection.getConnection();
			stmt = con.createStatement();
			
			String sql = "insert into customer values(0,'"+name+"','"+email+"','"+phone+"','"+username+"','"+password+"')";
			
			int rs = stmt.executeUpdate(sql);			
			
			if(rs > 0) {								
				isSuccess = true;
				
			}else {
				isSuccess = false;
			}
			
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		return isSuccess;
		
	}
	

	
	
	//Retrieve All Customer Details
	
	public static List<Customer> getcustomerDetails(String Id){
		
		int convertedId = Integer.parseInt(Id);							
		ArrayList<Customer> cus = new ArrayList<>();
		
		try {
			//call DB connection
			con = db_connection.getConnection();
			stmt = con.createStatement();
			
			String sql = "select * from customer where id ='"+convertedId+"'";
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {
				int id = rs.getInt(1);
				String name = rs.getString(2);
				String email = rs.getString(3);
				String phone = rs.getString(4);
				String username = rs.getString(5);
				String password = rs.getString(6);
				
				Customer c =new Customer(id,name, email, phone, username, password);
				cus.add(c);
			}
			
		}
		catch(Exception e) {
			e.printStackTrace();
		}
				
		return cus;
		
	}
	


}