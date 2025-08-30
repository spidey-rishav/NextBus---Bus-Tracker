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
<title>Manage Stops</title>
<link rel="stylesheet" href="manageStops.css">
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
    <h2>Manage Stops for Bus ID: <%= busId %></h2>

    <!-- Add Stop Form -->
    <form action="${pageContext.request.contextPath}/AddStopServlet" method="post" class="form-card">
        <input type="hidden" name="busId" value="<%= busId %>">
        <label>Stop Name:</label>
        <input type="text" name="stopName" required>
        
        <label>Sequence No:</label>
        <input type="number" name="sequenceNo" required>
        
        <label>Arrival Time:</label>
        <input type="time" name="arrivalTime" required>
        
        <button type="submit">➕ Add Stop</button>
    </form>
    
    <!-- Search -->
    <div class="search-bar">
        <form method="get" action="manageStops.jsp">
            <input type="hidden" name="busId" value="<%= busId %>">
            <input type="text" name="query" placeholder="Search stop by name or sequence..." value="<%= query != null ? query : "" %>">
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
                <th>Action</th>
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
                    <form action="${pageContext.request.contextPath}/UpdateStopServlet" method="post" class="status-form">
                        <input type="hidden" name="stopId" value="<%= s.getId() %>">
                        <select name="status" onchange="this.form.submit()">
                            <option value="Scheduled" <%= s.getStatus().equals("Scheduled") ? "selected" : "" %>>Scheduled</option>
                            <option value="Arriving" <%= s.getStatus().equals("Arriving") ? "selected" : "" %>>Arriving</option>
                            <option value="Arrived" <%= s.getStatus().equals("Arrived") ? "selected" : "" %>>Arrived</option>
                            <option value="Departed" <%= s.getStatus().equals("Departed") ? "selected" : "" %>>Departed</option>
                        </select>
                    </form>
                </td>
                <td>
                    <a href="${pageContext.request.contextPath}/EditStopServlet?id=<%= s.getId() %>&busId=<%= busId %>">✏️ Edit</a> |
                    <a href="${pageContext.request.contextPath}/DeleteStopServlet?id=<%= s.getId() %>&busId=<%= busId %>" onclick="return confirm('Delete this stop?');">🗑️ Delete</a>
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
