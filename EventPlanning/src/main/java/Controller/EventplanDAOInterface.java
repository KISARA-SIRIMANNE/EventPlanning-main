package Controller;

import java.sql.SQLException;
import Models.Eventplan;

public interface EventplanDAOInterface {
	
	public Eventplan getById(int planId) throws SQLException;
}
