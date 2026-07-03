package EventPlanningPackage;

import java.io.IOException;
import EventPlanningPackage.adminModel; // Ensure this matches the actual package

import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/updateServelet")
public class updateServelet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		int id = Integer.parseInt(request.getParameter("id")); 
		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String contact_number = request.getParameter("contact_number");
		String role = request.getParameter("role");
		String password = request.getParameter("password");
		
		boolean isTrue;
		isTrue = adminControl.updateDate(id, name, email, contact_number, role, password);
		
		if (isTrue ==true) {
			
			List<adminModel> eventDetails = adminControl.getById(String.valueOf(id));
			request.setAttribute("eventDetails", eventDetails);
			
			String alertMessage = "Data Update Successful";
			response.getWriter().println("<script> alert('"+alertMessage+"'); window.location.href = 'GetAllServelet' </script>");
			
		} else {
			RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
			dis2.forward(request, response);
		}

	}

}
