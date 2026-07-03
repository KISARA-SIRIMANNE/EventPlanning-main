package UserPackage;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/CustomerInsert")
public class CustomerInsert extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String phone = request.getParameter("phone");
		String username = request.getParameter("uid");
		String password = request.getParameter("psw");
		
		boolean isTrue;
		
		isTrue = CustomerDBUtil.insertcustomer(name, email, phone, username, password);							
		
		if(isTrue == true) {	
			
			String alertMessage = "Register Successful !!!! ";				
			response.getWriter().println("<script>alert('"+alertMessage+"');window.location.href='logn.jsp'</script>");		
			
		}else {
			
			
			String alertMessage = "Registration failed !!!! ";				
			response.getWriter().println("<script>alert('"+alertMessage+"');window.location.href='customerinsert.jsp'</script>");
			
			
		}
	
	}

}