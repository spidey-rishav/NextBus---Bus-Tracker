<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="Models.BusDAO,Models.Bus" %>
    <%
    int id = Integer.parseInt(request.getParameter("id"));
    Bus bus = BusDAO.getBusById(id);
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Bus</title>
<link rel="stylesheet" href="addBus.css">
</head>
<body>
	<header>
	    <div class="logo" onclick="window.location.href='../index.jsp';"><img alt="logo" src="../images/Logo.png"></div>
	    <nav>
	        <a href="staffDashboard.jsp">Dashboard</a>
	        <a href="../LogoutServlet">Logout</a>
	    </nav>
	</header>
    <h1>Edit Bus</h1>
    <form action="../UpdateBusServlet" method="post">
        <input type="hidden" name="id" value="<%= bus.getId() %>">

        <label>Bus Number:</label>
        <input type="text" name="busNumber" value="<%= bus.getBusNumber() %>" required><br><br>

        <label>Description:</label>
        <input type="text" name="description" value="<%= bus.getDescription() %>" required><br><br>

        <button type="submit">Update Bus</button>
    </form>
</body>

</html>