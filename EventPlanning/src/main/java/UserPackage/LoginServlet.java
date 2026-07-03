package UserPackage;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String username = request.getParameter("uid");											
		String password = request.getParameter("pass");
		
		int userid;
		
		userid = CustomerDBUtil.validate(username, password);
		System.out.println();
		
		try {
			
			if(userid > 0) {		
				
				HttpSession session = request.getSession();
				session.setAttribute("userid", userid);
				session.setAttribute("username", username);
				
				
				String alertMessage = "Login Successful";		
				response.getWriter().println("<script>alert('"+alertMessage+"'); window.location.href='GetAllEventServlet'</script> ");		
				
			}
			else {
				String alertMessage = "Invalid Login try again !! ";
				response.getWriter().println("<script>alert('"+alertMessage+"');window.location.href='logn.jsp'</script>");
			}
			
			
		}catch(Exception e) {
			e.printStackTrace();
		}
				
	}

}

