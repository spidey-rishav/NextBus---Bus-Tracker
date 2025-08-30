<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="Models.BusDAO, Models.Bus, java.util.List" %>
<%@ page session="true" %>
<%
	List<Bus> buses = BusDAO.getAllBuses();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Buses</title>
<link rel="stylesheet" href="viewBuses.css">
</head>
<body>
	<header>
	    <div class="logo" onclick="window.location.href='../index.jsp';"><img alt="logo" src="../images/Logo.png"></div>
	    <nav>
	        <a href="staffDashboard.jsp">Dashboard</a>
	        <a href="../LogoutServlet">Logout</a>
	    </nav>
	</header>
    <h1>Bus List</h1>
    <table>
        <tr>
            <th>Bus Number</th>
            <th>Routes</th>
            <th>Actions</th>
        </tr>
        <%
            for (Bus b : buses) {
        %>
        <tr onclick="window.location.href='manageStops.jsp?busId=<%= b.getId() %>'">
            <td><%= b.getBusNumber() %></td>
            <td><%= b.getDescription() %></td>
            <td>
			    <a href="editBus.jsp?id=<%= b.getId() %>"><img src="../images/edit.png"></a>
			    <a href="${pageContext.request.contextPath}/DeleteBusServlet?id=<%= b.getId() %>" onclick="return confirm('Are you sure you want to delete this bus?');"><img src="../images/delete.png"></a>
			</td>
        </tr>
        <%
            }
        %>
    </table>
</body>
</html>