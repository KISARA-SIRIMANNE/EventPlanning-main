package ProviderPackage;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class UPDATESERVLET
 */
@WebServlet("/UPDATESERVLET")
public class UPDATESERVLET extends HttpServlet {
private static final long serialVersionUID = 1L;
       
    

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		

	}
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	    String ID = request.getParameter("id");
	    String eventid = request.getParameter("eventid");
	    String servicetype = request.getParameter("servicetype");
	    String region = request.getParameter("region");
	    String budgetrange = request.getParameter("budgetrange");

	    // Debug: Print input parameters
	    System.out.println("DEBUG: Received Parameters -");
	    System.out.println("ID: " + ID);
	    System.out.println("Event ID: " + eventid);
	    System.out.println("Service Type: " + servicetype);
	    System.out.println("Region: " + region);
	    System.out.println("Budget Range: " + budgetrange);

	    boolean isTrue;
	    isTrue = AllocateServiceController.updatedata(ID, eventid, servicetype, region, budgetrange);

	    // Debug: Print result of update
	    System.out.println("DEBUG: Result of updatedata() - " + isTrue);

	    if (isTrue == true) {
	        List<AllocateServiceModel> servicedetails = AllocateServiceController.getById(ID);

	        // Debug: Print if service details are retrieved
	        if (servicedetails != null && !servicedetails.isEmpty()) {
	            System.out.println("DEBUG: Service details retrieved successfully.");
	        } else {
	            System.out.println("DEBUG: No service details found for ID: " + ID);
	        }

	        request.setAttribute("servicedetails", servicedetails);
	        String alertMessage = "Data update Successful";
	        response.getWriter().println("<script> alert('" + alertMessage + "'); window.location.href='DISPLAYSERVLET'</script>");
	    } else {
	        System.out.println("DEBUG: updatedata() returned false, forwarding to WRONG.jsp");
	        RequestDispatcher dis2 = request.getRequestDispatcher("WRONG.jsp");
	        dis2.forward(request, response);
	    }
	}


}
