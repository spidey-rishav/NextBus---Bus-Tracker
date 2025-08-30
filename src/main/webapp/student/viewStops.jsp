<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="Models.Stop" %>
<%@ page import="Models.StopDAO" %>

<%
    int busId = Integer.parseInt(request.getParameter("busId"));
    String query = request.getParameter("query");

    List<Stop> stops = StopDAO.getStopsByBusId(busId);

    if(query != null && !query.trim().isEmpty()){
        stops.removeIf(s -> 
            !(s.getStopName().toLowerCase().contains(query.toLowerCase()) 
              || String.valueOf(s.getSequenceNo()).equals(query)));
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Stops</title>
<link rel="stylesheet" href="viewStops.css">
</head>
<body>
	<header>
	    <div class="logo" onclick="window.location.href='../index.jsp';"><img alt="logo" src="../images/Logo.png"></div>
	    <nav>
	        <a href="studentDashboard.jsp">Dashboard</a>
	        <a href="../LogoutServlet">Logout</a>
	    </nav>
	</header>
<div class="container">
    <h2>Stops for Bus ID: <%= busId %></h2>
    
    <!-- Search Bar -->
    <div class="search-bar">
        <form method="get" action="viewStops.jsp">
            <input type="hidden" name="busId" value="<%= busId %>">
            <input type="text" name="query" placeholder="Search stop by name or sequence..."
                   value="<%= query != null ? query : "" %>">
            <button type="submit">Search</button>
        </form>
    </div>

    <!-- Stops Table -->
    <table>
        <thead>
            <tr>
                <th>Sequence</th>
                <th>Stop Name</th>
                <th>Arrival Time</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
        <%
            for(Stop s : stops){
        %>
            <tr>
                <td><%= s.getSequenceNo() %></td>
                <td><%= s.getStopName() %></td>
                <td><%= s.getArrivalTime() %></td>
                <td>
                    <span class="status <%= s.getStatus().toLowerCase() %>">
                        <%= s.getStatus() %>
                    </span>
                </td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>
</div>
</body>
</html>
