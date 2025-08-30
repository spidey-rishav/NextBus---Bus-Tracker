<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>login</title>
</head>
<link rel="stylesheet" href="loginStyle.css">
<body>
	<header>
        <div class="logo" onclick="window.location.href='index.jsp';">
            <img src="images/Logo.png" alt="logo">
        </div>
        <nav>
            <a href="index.jsp">Home</a>
            <a href="signup.jsp">sign up</a>
        </nav>
    </header>
    <main>
        <form action="LoginServlet" method="post">
            <h2>Login</h2>
            <input type="text" name="username" placeholder="username" required/>
            <input type="password" name="password" placeholder="Password" required/>
            <button type="submit">Login</button>
            <a href="signup.jsp">Not Registered? SignUp now!</a>
            
            <% if (request.getAttribute("error") != null) { %>
    			<div class="error"><%= request.getAttribute("error") %></div>
			<% } %>
        </form>
    </main>
</body>
</html>