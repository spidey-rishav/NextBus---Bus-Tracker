<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Next Bus</title>
<link href="style.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&display=swap" rel="stylesheet">
</head>
<body>
	<main>
        <header>
            <div class="logo" onclick="window.location.href='index.jsp';">
                <img src="images/Logo.png" alt="logo">
            </div>
            <nav>
                <a href="#">Home</a>
            </nav>
            <div class="register">
                <a href="login.jsp" class="btn">Login</a>
                <a href="signup.jsp" class="btn">Sign Up</a>
            </div>
        </header>
        <section class="intro">
            <h1>Never Miss Your College Bus Again</h1>
            <h4>Track your Bus in real-time with NextBus.</h4>
            <button onclick="window.location.href='login.jsp';">Get Started</button>
        </section>
    </main>
    <section class="detail">
        <div class="card">
            <h4>Features</h4>
            <ul>
                <li>🚌 Real-Time Tracking</li>
                <li>⏱ Accurate Schedules</li>
                <li>📍 GPS Integrated Maps</li>
                <li>🎓 Campus-Specific Routes</li>
            </ul>
        </div>
        <div class="card">
            <h4>Working</h4>
            <ol>
                <li>Choose your route</li>
                <li>View current location</li>
                <li>Catch your bus on time</li>
            </ol>
        </div>
        <div class="card">
            <h4>About Us</h4>
            <p>NextBus helps students and staff track college buses in real time. Simple, reliable, and built to make your campus commute easier.</p>
        </div>
        <div class="card">
            <h4>Contact Us</h4>
            <ul>
                <li>nextbus123@gmail.com</li>
            </ul>
        </div>
    </section>
    <footer>
        <div class="social"><a href="https://www.instagram.com/modi_rishav1"><img src="images/instagram.png" alt="instagram"></a></div>
        <div class="social"><a href="https://linkedin.com/in/rishav-modi-5a796b317"><img src="images/linkedin.png" alt="LinkedIn"></a></div>
        <div class="social"><a href="https://github.com/spidey-rishav"><img src="images/github.png" alt="GitHub"></a></div>
    </footer>
</body>
</html>