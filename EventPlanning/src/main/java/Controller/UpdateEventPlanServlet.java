package Controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Models.Eventplan;
import Services.Services;


@WebServlet("/UpdateEventPlanServlet")
public class UpdateEventPlanServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
		
	}


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		HttpSession session = request.getSession(false);
		
		int planid = Integer.parseInt(request.getParameter("planid"));
		String title = request.getParameter("title");
		String[] assignedProviders = request.getParameterValues("assignedProvider");
		String progress = request.getParameter("progress");
		String confirmedLocation = request.getParameter("confirmedLocation");
		String paymentStatus = request.getParameter("paymentStatus");
		String plannerNotes = request.getParameter("plannerNotes");
		int requestId = Integer.parseInt(request.getParameter("requestid"));
		int plannerId = (int) session.getAttribute("employeeId");
		
		boolean updatesuccess = Services.updateEventPlan(new Eventplan(planid, title, assignedProviders, progress, confirmedLocation, paymentStatus, plannerNotes, requestId, plannerId));
		
		if(updatesuccess) {
			
			request.getRequestDispatcher("PlannerdashboardServlet").forward(request, response);
		
		}else {
			
			response.getWriter().println("<script>alert('Update Failed!')</script");
		}
		
	}

}
