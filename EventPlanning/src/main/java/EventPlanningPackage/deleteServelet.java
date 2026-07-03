package EventPlanningPackage;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/deleteServelet")
public class deleteServelet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id = request.getParameter("id");
		boolean isTrue;
		
		isTrue = adminControl.deleteData(id);
		
		if (isTrue == true) {
			String alertMessage = "Data deletion is successful";
			response.getWriter().println("<script>alert('"+alertMessage+"');"+"window.location.href='GetAllServelet';</script>");
		} else {
			List <adminModel> eventDetails = adminControl.getById(id);
			
			request.setAttribute("eventDetails", eventDetails);
			RequestDispatcher dispatcher = request.getRequestDispatcher("wrong.jsp");
			dispatcher.forward(request, response);
		}
		
	}

}
