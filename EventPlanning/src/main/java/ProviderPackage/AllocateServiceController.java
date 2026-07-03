package ProviderPackage;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.ArrayList;
import java.util.List;

import EventPlanningPackage.db_connection;

import java.sql.ResultSet;
import java.sql.Statement; 

public class AllocateServiceController {
	// Insert function
	private static boolean isSuccess;
	private static Connection con = null;
	private static Statement stmt = null;
	private static ResultSet rs = null;
	
		public static boolean insertdata(String eventid, String servicetype, String region, String budgetrange) {
			boolean isSuccess = false;

			try {
				// DB connection call
				Connection con = db_connection.getConnection();
				stmt = con.createStatement();

				// SQL Query
				String sql = "INSERT INTO allocateservice (eventid, servicetype, region, budgetrange) VALUES (?, ?, ?, ?)";
				PreparedStatement stmt = con.prepareStatement(sql);

				stmt.setString(1, eventid);
				stmt.setString(2, servicetype);
				stmt.setString(3, region);
				stmt.setString(4, budgetrange);

				int rs = stmt.executeUpdate();

				if (rs > 0) {
					isSuccess = true;
				} else {
					isSuccess = false;
				}

			} catch (Exception e) {
				e.printStackTrace();
			}

			return isSuccess;
		}
		
		// GET BY ID
		public static List<AllocateServiceModel> getById(String ID) {

			int convertID = Integer.parseInt(ID);

			ArrayList<AllocateServiceModel> service = new ArrayList<>();

			try {
				// DB Connection
				Connection con = db_connection.getConnection();
				stmt = con.createStatement();

				// Query
				String sql = "Select * from where id '" + convertID + "'";

				rs = stmt.executeQuery(sql);

				while (rs.next()) {
					int id = rs.getInt(1);
					String eventid = rs.getString(2);
					String servicetype = rs.getString(3);
					String region = rs.getString(4);
					String budgetrange = rs.getString(5);

					AllocateServiceModel sr = new AllocateServiceModel(id, eventid, servicetype, region, budgetrange);
					service.add(sr);
				}

			} catch (Exception e) {
				e.printStackTrace();
			}
			return service;
		}

		// Get ALL data
		public static List<AllocateServiceModel> getAllService() {

			ArrayList<AllocateServiceModel> services = new ArrayList<>();

			try {
				// DB Connection
				Connection con = db_connection.getConnection();
				stmt = con.createStatement();

				// Query
				String sql = "Select * from allocateservice";
				rs = stmt.executeQuery(sql);

				while (rs.next()) {
					int id = rs.getInt(1);
					String eventid = rs.getString(2);
					String servicetype = rs.getString(3);
					String region = rs.getString(4);
					String budgetrange = rs.getString(5);

					AllocateServiceModel sr = new AllocateServiceModel(id, eventid, servicetype, region, budgetrange);
					services.add(sr);
				}

			} catch (Exception e) {
				e.printStackTrace();
			}
			return services;

		}

		public static boolean updatedata(String id, String eventid, String servicetype, String region, String budgetrange) {
			try {
				// DBCONNECTION
				Connection con = db_connection.getConnection();
				stmt = con.createStatement();

				// SQL QUERY
				String sql = "UPDATE allocateservice SET eventid='" + eventid + "',servicetype='" + servicetype
						+ "',region='" + region + "',BudgetRange='" + budgetrange + "'WHERE id='" + id + "'";

				int rs = stmt.executeUpdate(sql);

				if (rs > 0) {
					isSuccess = true;
				} else {
					isSuccess = false;
				}

			} catch (Exception e) {
				e.printStackTrace();

			}
			return isSuccess;

		}
		
		//DELETE DATA
		public static boolean deletedata(String id) {
			int convID= Integer.parseInt(id);
			
			try {
				//DBCONNECTION
				Connection con = db_connection.getConnection();
				stmt = con.createStatement();
				
				//SQL QUERY
				String sql= "DELETE FROM allocateservice WHERE id='"+convID+"'";
				int rs = stmt.executeUpdate(sql);
				
				if (rs > 0) {
					isSuccess = true;
				} else {
					isSuccess = false;
				}
				
			}
			catch(Exception e) {
				e.printStackTrace();
			}
			return isSuccess;
		}


}
