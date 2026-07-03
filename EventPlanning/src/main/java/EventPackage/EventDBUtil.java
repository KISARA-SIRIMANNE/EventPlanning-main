package EventPackage;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.http.HttpSession;

//import com.customer.DBConnect;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.http.HttpSession;

import EventPlanningPackage.db_connection;

public class EventDBUtil {
	private static boolean isSuccess;
	private static Connection con=null;
	private static Statement stmt=null;
	private static ResultSet rs=null;
	
	
	//insert Event
	
		public static boolean insertEvent(String name , String type , String venue ,String date, String contactNumber ,
										  String guestCount, String budget, String requiredServices, String description, int userid) {					
			boolean isSuccess = false;
			
			
			try {
				//Call DB connection
				
				con= db_connection.getConnection();
				stmt = con.createStatement();
				
				String sql = "insert into eventrequest(id,name,type,venue,date,contactNumber,guestCount,budget,requiredServices,description,userid) values(0,'"+name+"','"+type+"','"+venue+"','"+date+"','"+contactNumber+"',"
						+ "'"+guestCount+"','"+budget+"','"+requiredServices+"','"+description+"','"+userid+"')";
																								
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
	
		
		
		
		
		//update Event
		
		//update Event
		
	public static boolean updateEvent(int id ,String name , String type , String venue , String date,
			String contactNumber, String guestCount , String budget , String requiredServices ,String description) {
			
		try {
				
			//Call DB Connection
			con = db_connection.getConnection();
			stmt = con.createStatement();
				
			String sql = "UPDATE eventrequest SET name=?, type=?, venue=?, date=?, contactNumber=?, guestCount=?, budget=?, requiredServices=?, description=? WHERE id=?";
			PreparedStatement ps = con.prepareStatement(sql);

			ps.setString(1, name);
			ps.setString(2, type);
			ps.setString(3, venue);
			ps.setString(4, date);
			ps.setString(5, contactNumber);
			ps.setString(6, guestCount);
			ps.setString(7, budget);
			ps.setString(8, requiredServices);
			ps.setString(9, description);
			ps.setInt(10, id); 

			int rowsUpdated = ps.executeUpdate();
				
			if(rowsUpdated > 0) {
				isSuccess = true;
			}
			else {
				isSuccess = false;
			}
				
				
		}catch(Exception e) {
			e.printStackTrace();
		}

			
		return isSuccess;
	}
		
		
	
	
	//delete Event
	
		public static boolean deleteEvent(String id) {
			int convId = Integer.parseInt(id);
			
			
			try {
				//call DB connection
				con = db_connection.getConnection();
				stmt = con.createStatement();
				
				String sql = "delete from eventrequest where id ='"+convId+"'";	
				int r = stmt.executeUpdate(sql);
				
				if(r > 0) {
					isSuccess = true;
				}
				else {
					isSuccess = false;
				}
						
			}catch(Exception e) {
				e.printStackTrace();
			}
					
			return isSuccess;
		}
		
		
		
		
		//Get By ID
		
		public static List<Event> getByID(String Id){
			
			int convertedId = Integer.parseInt(Id);							
			ArrayList<Event> event = new ArrayList<>();
			
			try {
				//call DB connection
				con = db_connection.getConnection();
				stmt = con.createStatement();
				
				String sql = "select * from eventrequest where id ='"+convertedId+"'";
				rs = stmt.executeQuery(sql);
				
				while(rs.next()) {
					int id = rs.getInt(1);
					String name = rs.getString(2);
					String type = rs.getString(3);
					String venue = rs.getString(4);
					String date = rs.getString(5);
					String contactNumber = rs.getString(6);
					String guestCount = rs.getString(7);
					String budget = rs.getString(8);
					String requiredServices = rs.getString(9);
					String description = rs.getString(10);
		
					
					Event e =new Event(id,name, type, venue, date, contactNumber,guestCount,budget,requiredServices,description);
					event.add(e);
				}
				
			}
			catch(Exception e) {
				e.printStackTrace();
			}	
			
			return event;		
		}
	
		
		
		
		//Get All Event Details
		
		public static List<Event> getAllEventDetails(int userid){
			
			ArrayList <Event> event = new ArrayList<>();
			
			try {
				//DB connection
				con = db_connection.getConnection();
				stmt = con.createStatement();
				
				//Query
				String sql = "select * from eventrequest where userid='"+userid+"';";  
				rs = stmt.executeQuery(sql);
				
				while(rs.next()) {
					int id = rs.getInt(1);
					String name = rs.getString(2);
					String type = rs.getString(3);
					String venue = rs.getString(4);
					String date = rs.getString(5);
					String contactNumber = rs.getString(6);
					String guestCount = rs.getString(7);
					String budget = rs.getString(8);
					String requiredServices = rs.getString(9);
					String description = rs.getString(10);
					
					Event e =new Event(id, name, type, venue, date, contactNumber,guestCount,budget,requiredServices,description);
					event.add(e);
				}
				
			}
			catch(Exception e) {
				e.printStackTrace();			
			}
			
			return event;
		}


}
