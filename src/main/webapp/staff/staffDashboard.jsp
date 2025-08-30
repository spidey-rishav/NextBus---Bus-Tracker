<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page session="true" %>
<%
    String username = (String) session.getAttribute("username");
    String role = (String) session.getAttribute("role");

    if(username == null) {
        // If no session exists, redirect to login
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Staff Dashboard</title>
</head>
<link rel="stylesheet" href="staffDashboardStyle.css">
<body>
	<header>
	    <div class="logo" onclick="window.location.href='../index.jsp';"><img alt="logo" src="../images/Logo.png"></div>
	    <nav>
	        <a href="addBus.jsp">Add Bus</a>
	        <a href="viewBuses.jsp">View All Buses</a>
	        <a href="../LogoutServlet">Logout</a>
	    </nav>
	</header>
	
	<main>
	    <h1>Welcome, <%= session.getAttribute("name") %> (Staff)</h1>
	    <section class="dashboard-cards">
	        <div class="card">
	            <h2>Add Bus</h2>
	            <p>Add new bus details to the system.</p>
	            <a href="addBus.jsp" class="btn">Add Bus</a>
	        </div>
	        <div class="card">
	            <h2>View Buses</h2>
	            <p>See all registered buses.</p>
	            <a href="viewBuses.jsp" class="btn">View</a>
	        </div>
	    </section>
	</main>
</body>
</html>