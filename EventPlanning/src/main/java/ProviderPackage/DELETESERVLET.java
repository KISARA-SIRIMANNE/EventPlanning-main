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
 * Servlet implementation class DELETESERVLET
 */
@WebServlet("/DELETESERVLET")
public class DELETESERVLET extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)throws ServletException, IOException {

	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)throws ServletException, IOException {
		String id = request.getParameter("id");
		boolean isTrue;
		isTrue = AllocateServiceController.deletedata(id);
		if(isTrue == true) {
			String alertMessage= "Data delete successfull";
			response.getWriter().println("<script>alert('"+alertMessage+"');"+"window.location.href='DISPLAYSERVLET';</script>");
			
		}
		else {
			List<AllocateServiceModel> servicedetails = AllocateServiceController.getById(id);
			request.setAttribute("servicedetails", servicedetails);
			
			RequestDispatcher dispatcher = request.getRequestDispatcher("WRONG.jsp");
			dispatcher.forward(request, response);
		}

	}

}
