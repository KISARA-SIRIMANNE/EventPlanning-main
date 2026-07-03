package Controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Services.Services;


@WebServlet("/Deleteventplanservlet")
public class Deleteventplanservlet extends HttpServlet {
	 
	private static final long serialVersionUID = 1L;

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		int planid = Integer.parseInt(request.getParameter("planid"));
		
		boolean successdelete = Services.deleteEventPlan(planid);
		
		if(successdelete) {
			
			response.sendRedirect("PlannerdashboardServlet");
			
		}else {
			
			System.out.println("Couldn't delete the row!");
		}
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
	}

}
