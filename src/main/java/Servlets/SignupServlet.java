package Servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import Models.PasswordUtil;
import Models.User;
import Models.UserDAO;

/**
 * Servlet implementation class SignupServlet
 */
@WebServlet("/SignupServlet")
public class SignupServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public SignupServlet() {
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
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String fullname = request.getParameter("fullname");
		String email = request.getParameter("email");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String confirmpassword = request.getParameter("confirmpassword");
        String role = request.getParameter("role"); // "student" or "staff"

        if(!password.equals(confirmpassword)) {
        	request.setAttribute("error", "Password not same!");
        	request.getRequestDispatcher("signup.jsp").forward(request, response);
        	return;
        }
        
        if (username == null || password == null || role == null || username.isEmpty() || password.isEmpty()) {
            request.setAttribute("error", "Please fill all details correctly!");
            request.getRequestDispatcher("signup.jsp").forward(request, response);
            return;
        }

        if (UserDAO.usernameExists(username)) {
            request.setAttribute("error", "Username already exists.");
            request.getRequestDispatcher("signup.jsp").forward(request, response);
            return;
        }

        String hashed = PasswordUtil.hash(password);
        User user = new User(username, email, hashed, role, fullname);
        boolean ok = UserDAO.registerUser(user);
        if (ok) {
            response.sendRedirect("login.jsp?signup=success");
        } else {
            request.setAttribute("error", "Registration failed. Try again.");
            request.getRequestDispatcher("signup.jsp").forward(request, response);
        }
	}

}
