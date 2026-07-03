package EventPlanningPackage;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/StaffLoginServlet")
public class StaffLoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        String role = adminControl.validateLogin(email, password);

        if (role != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", email);
            session.setAttribute("role", role);

            switch (role.toLowerCase()) {
                case "admin":
                    response.sendRedirect("adminDashboard.jsp");
                    break;
                case "service provider":
                    response.sendRedirect("spinsert.jsp");
                    break;
                case "event planner":
                    response.sendRedirect("PlannerdashboardServlet");
                    break;
                case "user":
                    response.sendRedirect("userdashboard.jsp");
                    break;
                default:
                    response.sendRedirect("staffLogin.jsp"); // fallback
            }
        } else {
            response.sendRedirect("staffLogin.jsp?error=invalid");
        }
    }
}
