package Servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import Models.Stop;
import Models.StopDAO;

/**
 * Servlet implementation class EditStopServlet
 */
@WebServlet("/EditStopServlet")
public class EditStopServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public EditStopServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		int stopId = Integer.parseInt(request.getParameter("id"));
        int busId = Integer.parseInt(request.getParameter("busId"));

        Stop stop = StopDAO.getStopById(stopId);

        request.setAttribute("stop", stop);
        request.setAttribute("busId", busId);
        request.getRequestDispatcher(request.getContextPath() + "/staff/editStops.jsp").forward(request, response);
	}

}
