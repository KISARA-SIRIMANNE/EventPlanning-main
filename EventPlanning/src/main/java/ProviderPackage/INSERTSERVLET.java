package ProviderPackage;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class INSERTSERVLET
 */
@WebServlet("/INSERTSERVLET")
public class INSERTSERVLET extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)throws ServletException, IOException {
		String eventid = request.getParameter("eventid");
		String servicetype  = request.getParameter("servicetype");
		String region = request.getParameter("region");
		String budgetrange = request.getParameter("budgetrange");
		
		boolean isTrue;
		
		isTrue = AllocateServiceController.insertdata(eventid, servicetype, region, budgetrange);
		
		if(isTrue == true) {
			String alertMessage = "Data insert Successfull";
			response.getWriter().println("<script> alert('"+alertMessage+"'); window.location.href='DISPLAYSERVLET'</script>");
			
		}
		else {
			RequestDispatcher dis2 = request.getRequestDispatcher("WRONG.jsp");
			dis2.forward(request, response);
		}
		

	}

}
