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
 * Servlet implementation class AddStopServlet
 */
@WebServlet("/AddStopServlet")
public class AddStopServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AddStopServlet() {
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
		int busId = Integer.parseInt(request.getParameter("busId"));
        String stopName = request.getParameter("stopName");
        int sequenceNo = Integer.parseInt(request.getParameter("sequenceNo"));
        String arrivalTime = request.getParameter("arrivalTime");

        Stop stop = new Stop();
        stop.setBusId(busId);
        stop.setStopName(stopName);
        stop.setSequenceNo(sequenceNo);
        stop.setArrivalTime(arrivalTime);
        stop.setStatus("Scheduled"); // default

        StopDAO.addStop(stop);

        response.sendRedirect(request.getContextPath() + "/staff/manageStops.jsp?busId=" + busId);
	}

}
