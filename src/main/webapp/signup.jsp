<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>signUp</title>
</head>
<link rel="stylesheet" href="signupStyle.css">
<body>
	<header>
        <div class="logo" onclick="window.location.href='index.jsp';">
            <img src="images/Logo.png" alt="logo">
        </div>
        <nav>
            <a href="index.jsp">Home</a>
        </nav>
    </header>
    <main>
        <form action="SignupServlet" method="post">
            <h2>SIGN UP</h2>
            <input type="text" name="fullname" placeholder="Name">
            <input type="email" name="email" placeholder="Email">
            <input type="text" name="username" placeholder="username">
            <input type="password" name="password" placeholder="Password">
            <input type="password" name="confirmpassword" placeholder="Confirm Password">
            <div class="role">
                <label><input type="radio" name="role" value="student" />Student</label>
                <label><input type="radio" name="role" value="staff" />Staff</label>
            </div>
            <button>Sign up</button>
            <a href="login.jsp">Already have account? login now!</a>
            
            <% if (request.getAttribute("error") != null) { %>
    			<div class="error"><%= request.getAttribute("error") %></div>
			<% } %>

        </form>
    </main>
</body>
</html>