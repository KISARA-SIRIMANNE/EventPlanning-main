package Controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Models.Eventplan;
import Models.Eventrequest;
import Services.Services;


@WebServlet("/PlannerdashboardServlet")
public class PlannerdashboardServlet extends HttpServlet {
	
	private static final long serialVersionUID = 1L;
       

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		HttpSession session = request.getSession(false);
		
		if(session != null) {
			
			ArrayList<Eventrequest> eventrq = Services.getEventRequests((int) session.getAttribute("employeeId"));
			ArrayList<Eventplan> eventplans = Services.getEventPlans((int) session.getAttribute("employeeId")); 
			
			System.out.println(eventrq);
			System.out.println(eventplans);
			
			request.setAttribute("eventrequests", eventrq);
			request.setAttribute("eventplans", eventplans);
			RequestDispatcher dispatcher = request.getRequestDispatcher("EventPlannerDashboard.jsp");
			dispatcher.forward(request, response);
			
		}else {
			
			response.sendRedirect("employeeLogin.jsp");
		}
		
	}


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		doGet(request, response);
	}

}
