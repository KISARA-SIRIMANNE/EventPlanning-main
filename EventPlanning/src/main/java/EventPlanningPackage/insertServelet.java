package EventPlanningPackage;

import java.io.IOException;


import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/insertServelet")
public class insertServelet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String contact_number = request.getParameter("contact_number");
		String role = request.getParameter("role");
		String password = request.getParameter("password");
		
		
		boolean isTrue = false;
		String errorMessage = null;
		
		try {
            isTrue = adminControl.insertdata(name, email, contact_number, role, password);
        } catch (IllegalArgumentException ve) {
            // Custom validation exception caught
            errorMessage = ve.getMessage();
        } catch (Exception e) {
            e.printStackTrace();
            errorMessage = "Something went wrong while inserting data!";
        }
		
		
		if (isTrue ==true) {
			String alertMessage = "Data Insert Successful";
			response.getWriter().println("<script> alert('"+alertMessage+"'); window.location.href = 'GetAllServelet' </script>");
			
		} else {
			
			RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
			dis2.forward(request, response);
		}
		
	}

}
