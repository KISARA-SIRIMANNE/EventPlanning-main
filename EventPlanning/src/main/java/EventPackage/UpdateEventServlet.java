package EventPackage;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import UserPackage.Customer;
import UserPackage.CustomerDBUtil;


@WebServlet("/UpdateEventServlet")
public class UpdateEventServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		int id = Integer.parseInt(request.getParameter("id"));
		String name = request.getParameter("name");
		String type = request.getParameter("type");
		String venue = request.getParameter("venue");
		String date = request.getParameter("date");
		String contactNumber = request.getParameter("contactNumber");
		String guestCount = request.getParameter("guestCount");
		String budget = request.getParameter("budget");
		String requiredServices = request.getParameter("requiredServices");
		String description = request.getParameter("description");
		
		boolean isTrue;
		
		isTrue = EventDBUtil.updateEvent(id, name, type, venue, date, contactNumber, guestCount, budget, requiredServices, description);
		
		try {
			if(isTrue == true){

				String alertMessage = "Event request update Successful";	
				response.getWriter().println("<script>alert('"+alertMessage+"'); window.location.href='GetAllEventServlet'</script> ");					
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}																						
		
	}

}

