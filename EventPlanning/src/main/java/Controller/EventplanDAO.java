package Controller;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import Models.Eventplan;

public class EventplanDAO implements EventplanDAOInterface{
	
	private Connection conn;
	
	public EventplanDAO() throws SQLException, ClassNotFoundException{

		conn = DBConnection.getInstance().getConnection();
		
	}
	
	
	public Eventplan getById(int planId) throws SQLException{
		
		Eventplan plan;
		String sql = "SELECT * FROM eventplan WHERE planid=?";
		
		try {
			
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setInt(1, planId);
			ResultSet rs = ps.executeQuery();
			
			if(rs.next()) {
				
				plan = new Eventplan(rs.getInt(1), rs.getString(2), rs.getString(3).split(","), rs.getString(4), rs.getString(5), rs.getString(6), rs.getString(7), rs.getInt(8), rs.getInt(9));
			
			}else {
				
				plan = null;
			}
			
		}catch(SQLException e) {
			
			System.out.println("Error in database connectivity!");
			plan = null;
			e.printStackTrace();
		}
		
		
		return plan;
	}
}
