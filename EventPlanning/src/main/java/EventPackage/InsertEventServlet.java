package EventPackage;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/InsertEventServlet")
public class InsertEventServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		HttpSession session = request.getSession(false);
		int userid = (int)session.getAttribute("userid");
		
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
		
		isTrue = EventDBUtil.insertEvent(name, type, venue, date, contactNumber, guestCount, budget, requiredServices, description, userid);
		
		try {
			
			if(isTrue == true) {
				
				String alertMessage = "Event request insert Successful";		
				response.getWriter().println("<script>alert('"+alertMessage+"'); window.location.href='GetAllEventServlet'</script> ");
								
			}
			else {
				
				String alertMessage = "Invalid !! resubmit again";		
				response.getWriter().println("<script>alert('"+alertMessage+"'); window.location.href='insertevent.jsp'</script> ");		
				 
			}
						
		}catch(Exception e) {
			e.printStackTrace();
		}	
		
	}

}
