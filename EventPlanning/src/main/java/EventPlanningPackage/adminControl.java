package EventPlanningPackage;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.ArrayList;
import java.util.List;
import java.sql.ResultSet;
import java.sql.Statement;

public class adminControl {
	
	//connect to db
	private static boolean isSuccess;
	private static Connection con = null;
	private static Statement stmt = null;
	private static ResultSet rs = null;
	
	//insert data function
	public static boolean insertdata (String name, String email, String contact_number, String role, String password) {
		boolean isSuccess =false;
		
		try {
			
			con= db_connection.getConnection();
			stmt= con.createStatement();
			
			
			//SQL query
			String sql = "insert into admin values(0, '"+name+"', '"+email+"','"+contact_number+"','"+role+"','"+password+"')";
			int rs = stmt.executeUpdate(sql);
			
			if (rs>0) {
				isSuccess = true;
			} else {
				isSuccess = false;
			}
	
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		return isSuccess;
	}
	
	public static List<adminModel> getById (String Id){
		
		int convertedId = Integer.parseInt(Id);
		
		ArrayList <adminModel> admin = new ArrayList<>();
		
		try {
			//db connection
			con= db_connection.getConnection();
			stmt= con.createStatement();
			
			String sql = "select * from admin where id = '"+convertedId+"'";

			
			rs = stmt.executeQuery(sql);
			
			while (rs.next()) {
				int id = rs.getInt(1);
				String name = rs.getString(2);
				String email = rs.getString(3);
				String contact_number = rs.getString(4);
				String role = rs.getString(5);
				String password = rs.getString(6);
				
				adminModel bk = new adminModel(id, name, email, contact_number, role, password);
				admin.add(bk);
				
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		return admin;
	}
	
	public static List<adminModel> getAllEvent(){
		
		ArrayList<adminModel> admin = new ArrayList<>();

		try {
			//db connection
			con= db_connection.getConnection();
			stmt= con.createStatement();
			
			String sql = "select * from event";
			
			rs = stmt.executeQuery(sql);
			
			while (rs.next()) {
				int id = rs.getInt(1);
				String name = rs.getString(2);
				String email = rs.getString(3);
				String contact_number = rs.getString(4);
				String role = rs.getString(5);
				String password = rs.getString(6);
				
				adminModel bk = new adminModel(id, name, email, contact_number, role, password);
				admin.add(bk);
				
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		return admin;
	}
	
	public static boolean updateDate(int id, String name, String email, String contact_number, String role, String password) {
		try {
			//db connection
			con= db_connection.getConnection();
			stmt= con.createStatement();
			
			String sql = "UPDATE admin SET name = '" + name + "', email = '" + email + "', contact_number = '" + contact_number + "', role = '" + role + "', password = '" + password + "' WHERE id = '" + id + "'";


			int rs = stmt.executeUpdate(sql);
			

			if (rs>0) {
				isSuccess = true;
			} else {
				isSuccess = false;
			}
			
		} catch(Exception e) {
			e.printStackTrace();
		}
		
		return isSuccess;
	}
	
	public static boolean deleteData (String id) {
		
		int conID = Integer.parseInt(id);
		
		try {
			//db connection
			con= db_connection.getConnection();
			stmt= con.createStatement();
			
			String sql = "delete from admin where id= '"+conID+"'";
			

			int rs = stmt.executeUpdate(sql);
			

			if (rs>0) {
				isSuccess = true;
			} else {
				isSuccess = false;
			}
			
		} catch(Exception e) {
			e.printStackTrace();
		}
		
		return isSuccess;
	
		
	}
	
	public static String validateLogin(String email, String password) {
	    String role = null;

	    try {
	        con = db_connection.getConnection();
	        
	        
	        String sql = "SELECT role FROM eventplanner.admin WHERE email=? AND password=?";
	        
	        
	        PreparedStatement ps = con.prepareStatement(sql);
	        
	        ps.setString(1, email);
	        ps.setString(2, password);

	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {
	            role = rs.getString("role"); // Get the role if login is valid
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return role; // Return the role or null
	}


}
