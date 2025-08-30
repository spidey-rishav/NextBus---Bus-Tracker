package Servlets;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import Models.Bus;
import Models.BusDAO;

/**
 * Servlet implementation class AddBusServlet
 */
@WebServlet("/AddBusServlet")
public class AddBusServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AddBusServlet() {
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
		String busNumber = request.getParameter("busNumber");
        String description = request.getParameter("description");

        Bus bus = new Bus();
        bus.setBusNumber(busNumber);
        bus.setDescription(description);

        if (BusDAO.addBus(bus)) {
            response.sendRedirect("staff/viewBuses.jsp");
        } else {
            request.setAttribute("error", "Failed to add bus. Please try again.");
            RequestDispatcher rd = request.getRequestDispatcher("staff/addBus.jsp");
            rd.forward(request, response);
        }
	}

}
