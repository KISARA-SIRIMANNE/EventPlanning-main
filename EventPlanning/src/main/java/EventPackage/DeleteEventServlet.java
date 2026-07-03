package EventPackage;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


@WebServlet("/DeleteEventServlet")
public class DeleteEventServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String id= request.getParameter("id");
		
		boolean isTrue;
		
		isTrue = EventDBUtil.deleteEvent(id);
		
		try {
			
			if(isTrue == true) {
								
				String alertMessage = "Event request delete successful !";
				response.getWriter().println("<script>alert('"+alertMessage+"');"+"window.location.href='GetAllEventServlet'; </script>");
							
			}
			else {
				
				HttpSession session = request.getSession(false);
				
				List<Event> eventDetails = EventDBUtil.getAllEventDetails((int)session.getAttribute("userid"));
				request.setAttribute("eventDetails", eventDetails);					
				
				RequestDispatcher dispatcher = request.getRequestDispatcher("profile.jsp");	
				dispatcher.forward(request, response);				
			}
						
		}catch(Exception e) {
			e.printStackTrace();
		}
		
	}

}
