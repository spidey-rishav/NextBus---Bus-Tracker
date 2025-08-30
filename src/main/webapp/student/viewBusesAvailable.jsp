<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.util.List" %>
	<%@ page import="Models.BusDAO, Models.Bus" %>
	<%
	    List<Bus> buses = (List<Bus>) request.getAttribute("busList");
	
	    if (buses == null) {
	        // If servlet didn’t set it (e.g., direct access), load all
	        buses = BusDAO.getAllBuses();
	    }
	%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Available Buses</title>
</head>
<link rel="stylesheet" href="viewBusesAvailable.css">
<body>
	<header>
	    <div class="logo" onclick="window.location.href='../index.jsp';"><img alt="logo" src="../images/Logo.png"></div>
	    <nav>
	        <a href="studentDashboard.jsp">Dashboard</a>
	        <a href="../LogoutServlet">Logout</a>
	    </nav>
	</header>
	<main>
	    <div class="container">
	        <h1 class="title">🚍 Available Buses</h1>
	        <form action="../SearchBusServlet" method="get" class="search-form">
			    <input type="text" name="query" placeholder="Search by Bus Number or Stop..." 
			           value="<%= request.getParameter("query") != null ? request.getParameter("query") : "" %>">
			    <button type="submit">Search</button>
			</form>
	
	        <div class="bus-grid">
	            <%
	                if (buses != null && !buses.isEmpty()) {
	                    for (Bus b : buses) {
	            %>
	                <div class="bus-card" onclick="window.location.href='viewStops.jsp?busId=<%= b.getId() %>'">
	                    <h2><%= b.getBusNumber() %></h2>
	                    <p><%= b.getDescription() %></p>
	                </div>
	            <%
	                    }
	                } else {
	            %>
	                <p class="empty-msg">No buses available at the moment.</p>
	            <%
	                }
	            %>
	        </div>
	    </div>
	</main>
</body>
</html>