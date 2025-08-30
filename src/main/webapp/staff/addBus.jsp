<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>add bus</title>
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
	<body>
    <h1>Add New Bus</h1>
    <form action="../AddBusServlet" method="post">
        <label>Bus Number:</label>
        <input type="text" name="busNumber" required><br>

        <label>Description:</label>
        <textarea name="description" required></textarea><br>

        <button type="submit">Add Bus</button>
    </form>

    <a href="staffDashboard.jsp">Back to Dashboard</a>
</body>
</html>