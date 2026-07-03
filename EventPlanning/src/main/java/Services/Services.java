package Services;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import Models.Employeedetails;
import Models.Eventplan;
import Models.Eventrequest;
import Controller.DBConnection;

public class Services {
	
	public static Employeedetails employeeLogin(String email, String password) throws SQLException, ClassNotFoundException {
		
		Employeedetails emp = null;
		
		try {
			
			Connection conn = DBConnection.getInstance().getConnection();
			
			String sql = "SELECT * FROM admin WHERE email=? AND password=?;";
			
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, email);
			ps.setString(2, password);
			ResultSet rs = ps.executeQuery();
			
			if(rs.next()) {
				
				int id = rs.getInt(1);
				String name = rs.getString(2);
				String mail = rs.getString(3);
				String contactNumber = rs.getString(4);
				String role = rs.getString(5);
				String pwd = rs.getString(6);
				
				emp = new Employeedetails(id, name, mail, contactNumber, role, pwd);	
			}
			
		}catch(SQLException | ClassNotFoundException e) {
			
			System.out.println("Error in validation!");
			e.printStackTrace();
		}
		
		return emp;
	}
	
	
	public static ArrayList<Eventrequest> getEventRequests(int employeeId){
		
		ArrayList<Eventrequest> eventrq = new ArrayList<>();
		
		try {
			
			Connection conn = DBConnection.getInstance().getConnection();
			
			String sql = "SELECT * FROM eventrequest WHERE plannerid=?;";
			
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setInt(1, employeeId);
			ResultSet rs = ps.executeQuery();
			
			while(rs.next()) {
				
				int requestId = rs.getInt(1);
				String name = rs.getString(2);
				String type = rs.getString(3);
				String venue = rs.getString(4);
				String date = rs.getString(5);
				int contactNumber = rs.getInt(6);
				int guestCount = rs.getInt(7);
				double budget = rs.getDouble(8);
				String requiredServices = rs.getString(9);
				String description = rs.getString(10);
				int oragnizerId = rs.getInt(11);
				
				
				eventrq.add(new Eventrequest(requestId, name, type, venue, date, contactNumber, guestCount, budget, requiredServices, description, oragnizerId));	
			}
			
		}catch(SQLException | ClassNotFoundException e) {
			
			System.out.println("Error in validation!");
			e.printStackTrace();
		}
		
		return eventrq;
	}
	
	
	public static ArrayList<Eventplan> getEventPlans(int employeeId){
		
		ArrayList<Eventplan> plans = new ArrayList<>();
		
		try {
			
			Connection conn = DBConnection.getInstance().getConnection();
			
			String sql = "SELECT * FROM eventplan WHERE plannerid=?;";
			
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setInt(1, employeeId);
			ResultSet rs = ps.executeQuery();
			
			while(rs.next()) {
				
				int planid = rs.getInt(1);
				String title = rs.getString(2);
				String[] assignedProviders = rs.getString(3).split(",");
				String progress = rs.getString(4);
				String confirmedLocation = rs.getString(5);
				String paymentStatus = rs.getString(6);
				String plannerNotes = rs.getString(7);
				int requestId = rs.getInt(8);
				int plannerId = rs.getInt(9);
				
				
				plans.add(new Eventplan(planid, title, assignedProviders, progress, confirmedLocation, paymentStatus, plannerNotes, requestId, plannerId));	
			}
			
		}catch(SQLException | ClassNotFoundException e) {
			
			System.out.println("Error in validation!");
			e.printStackTrace();
		}
		
		return plans;
	}
	
	
	public static boolean insertEventPlanData(Eventplan plan) {
		
		boolean success;
		
		try {
			
			Connection conn = DBConnection.getInstance().getConnection();
			
			String sql = "INSERT INTO eventplan(title, assignedproviders, progress, confirmedlocation, paymentstatus, plannernotes, requestid, plannerid) VALUES (?,?,?,?,?,?,?,?);";
			
			PreparedStatement ps = conn.prepareStatement(sql);
			
			ps.setString(1, plan.getTitle());
			ps.setString(2, plan.getAssignedProvidersAsString());
			ps.setString(3, plan.getProgress());
			ps.setString(4, plan.getConfirmedLocation());
			ps.setString(5, plan.getPaymentStatus());
			ps.setString(6, plan.getPlannerNotes());
			ps.setInt(7, plan.getRequestId());
			ps.setInt(8, plan.getPlannerId());
			
			if(ps.executeUpdate() > 0) {
				
				success = true;
			}else {
				
				success = false;
			}
			
		}catch(SQLException | ClassNotFoundException e) {
			
			System.out.println("Error in database connectivity!");
			success = false;
			e.printStackTrace();
		}
		
		return success;
		
	}

	
	public static boolean deleteEventPlan(int planid) {
		
		boolean deleteSuccess;
		
		try {
			
			Connection conn = DBConnection.getInstance().getConnection();
			
			String sql = "DELETE FROM eventplan WHERE planid=?;";
			
			PreparedStatement ps = conn.prepareStatement(sql);
			
			ps.setInt(1, planid);
			
			ps.executeUpdate();
			deleteSuccess = true;
				
		
			
		}catch(SQLException | ClassNotFoundException e) {
			
			System.out.println("Error in validation!");
			deleteSuccess = false;
			e.printStackTrace();
		}
		
		return deleteSuccess;
			
	}
	
	public static boolean updateEventPlan(Eventplan plan) {
		
		boolean success;
		
		try {
			
			Connection conn = DBConnection.getInstance().getConnection();
			
			String sql = "UPDATE eventplan SET " +
		             "title = ?, " +
		             "assignedproviders = ?, " +
		             "progress = ?, " +
		             "confirmedlocation = ?, " +
		             "paymentstatus = ?, " +
		             "plannernotes = ?, " +
		             "requestid = ?, " +
		             "plannerid = ? " +
		             "WHERE planid = ?";
			
			PreparedStatement ps = conn.prepareStatement(sql);
			
			ps.setString(1, plan.getTitle());
			ps.setString(2, plan.getAssignedProvidersAsString());
			ps.setString(3, plan.getProgress());
			ps.setString(4, plan.getConfirmedLocation());
			ps.setString(5, plan.getPaymentStatus());
			ps.setString(6, plan.getPlannerNotes());
			ps.setInt(7, plan.getRequestId());
			ps.setInt(8, plan.getPlannerId());
			ps.setInt(9, plan.getPlanid());
			
			if(ps.executeUpdate() > 0) {
				
				success = true;
			}else {
				
				success = false;
			}
			
		}catch(SQLException | ClassNotFoundException e) {
			
			System.out.println("Error in database connectivity!");
			success = false;
			e.printStackTrace();
		}
		
		return success;
	}
	
}
