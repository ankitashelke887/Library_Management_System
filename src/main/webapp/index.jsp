<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Library Management System</title>


<style>

*{
	margin:0;
	padding:0;
	box-sizing:border-box;
	font-family:Arial, Helvetica, sans-serif;
}


body{
	background:#f4f6f9;
}


/* Header */

header{

	background:#1e3a8a;
	color:white;
	padding:20px 50px;
	display:flex;
	justify-content:space-between;
	align-items:center;

}


header h2{

	font-size:30px;

}


nav a{

	color:white;
	text-decoration:none;
	margin-left:20px;
	font-weight:bold;

}



/* Hero */

.hero{

	height:90vh;

	background:
	linear-gradient(rgba(0,0,0,.6),rgba(0,0,0,.6)),
	url("https://images.unsplash.com/photo-1521587760476-6c12a4b040da?auto=format&fit=crop&w=1500&q=80");

	background-size:cover;

	background-position:center;

	display:flex;

	justify-content:center;

	align-items:center;

	text-align:center;

	color:white;

}



.hero-content{

	width:70%;

}



.hero-content h1{

	font-size:55px;

	margin-bottom:20px;

}



.hero-content p{

	font-size:20px;

	line-height:30px;

	margin-bottom:35px;

}



/* Buttons */

.buttons{

	display:flex;

	justify-content:center;

	gap:20px;

}


.login-btn,
.register-btn{

	text-decoration:none;

	color:white;

	padding:15px 40px;

	font-size:20px;

	border-radius:8px;

	transition:.3s;

}



.login-btn{

	background:#f59e0b;

}


.login-btn:hover{

	background:#d97706;

}



.register-btn{

	background:#2563eb;

}


.register-btn:hover{

	background:#1d4ed8;

}




/* About */

.about{

	padding:70px;

	text-align:center;

}



.about h2{

	color:#1e3a8a;

	margin-bottom:20px;

	font-size:36px;

}



.about p{

	font-size:18px;

	color:#555;

	line-height:30px;

	width:80%;

	margin:auto;

}



/* Footer */

footer{

	background:#1e3a8a;

	color:white;

	text-align:center;

	padding:18px;

	margin-top:50px;

}


</style>


</head>


<body>


<header>

<h2>
📚 Library Management System
</h2>


<nav>

<a href="#">Home</a>

<a href="#">About</a>

<a href="#">Contact</a>

</nav>


</header>




<section class="hero">


<div class="hero-content">


<h1>
Welcome to Library Management System
</h1>



<p>
Manage books, members, borrowing records, and library activities efficiently through a simple and user-friendly system.
</p>



<div class="buttons">


<a href="login.jsp" class="login-btn">
Login
</a>


<a href="register.jsp" class="register-btn">
Register
</a>


</div>


</div>


</section>





<section class="about">


<h2>
About Our Library
</h2>


<p>

Our Library Management System provides an easy way to organize books,
track issued books, manage users, and maintain complete library records.
It helps librarians and students access resources quickly and efficiently.

</p>


</section>





<footer>

<p>
© 2026 Library Management System | All Rights Reserved.
</p>

</footer>


</body>

</html>