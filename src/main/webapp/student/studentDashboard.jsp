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
<title>Student Dashboard</title>
<link rel="stylesheet" type="text/css" href="studentDashboardStyle.css">
</head>

<body>
	<header>
	    <div class="logo" onclick="window.location.href='../index.jsp';"><img alt="logo" src="../images/Logo.png"></div>
	    <nav>
	        <a href="viewBusesAvailable.jsp">View Buses</a>
	        <a href="../LogoutServlet">Logout</a>
	    </nav>
	</header>
	
	<main>
	    <h1>Welcome, <%= session.getAttribute("name") %> (Student)</h1>
	    <section class="dashboard-cards">
	        <div class="card">
	            <h2>View Bus Routes</h2>
	            <p>Check the available buses and routes.</p>
	            <a href="viewBusesAvailable.jsp" class="btn">View</a>
	        </div>
	    </section>
	</main>
</body>
</html>