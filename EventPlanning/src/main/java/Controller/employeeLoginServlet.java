package Controller;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Models.Employeedetails;
import Services.Services;

@WebServlet("/employeeLoginServlet")
public class employeeLoginServlet extends HttpServlet {
	
	private static final long serialVersionUID = 1L;
       


	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		
		try {
			
			Employeedetails empdt = Services.employeeLogin(email, password);
			
			if(empdt != null) {
				
				HttpSession session = request.getSession();
				session.setAttribute("employeeId", empdt.getId());
				session.setAttribute("username", empdt.getName());
				
				request.setAttribute("loginstatus", "success");
				
				request.getRequestDispatcher("/PlannerdashboardServlet").forward(request, response);
				
			}else {
				
				String loginstatus = "failed";
				response.sendRedirect("employeeLogin.jsp?loginstatus=" + loginstatus);			
				
			}
			
		} catch (ClassNotFoundException | SQLException e) {
			
			System.out.println("Error in Servlet Validation!");
			e.printStackTrace();
		}
	}

}
