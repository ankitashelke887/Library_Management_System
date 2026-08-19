<%@page import="com.library.dto.Users"%>
<%@page session="true"%>

<%
Users user = (Users) session.getAttribute("user");

if(user == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>


<meta charset="UTF-8">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<title>User Dashboard</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    background:#eef3f9;
}

/* Header */

.header{
    height:80px;
    background:linear-gradient(135deg,#1e3c72,#2a5298);
    color:white;
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:0 40px;
    box-shadow:0 3px 10px rgba(0,0,0,.2);
}

.logo{
    font-size:32px;
    font-weight:bold;
}

.user{
    font-size:18px;
}

/* Welcome */

.banner{
    width:92%;
    margin:35px auto;
    background:white;
    border-radius:15px;
    padding:35px;
    box-shadow:0 6px 18px rgba(0,0,0,.1);
}

.banner h1{
    color:#1e3c72;
    margin-bottom:10px;
}

.banner p{
    color:#666;
    font-size:18px;
}

/* Stats */

.stats{

    width:92%;
    margin:auto;

    display:grid;
    grid-template-columns:repeat(4,1fr);
    gap:20px;
}

.stat{

    background:white;
    border-radius:12px;
    padding:25px;
    text-align:center;
    box-shadow:0 5px 15px rgba(0,0,0,.1);

}

.stat h2{

    color:#2a5298;
    margin-bottom:8px;

}

.stat p{

    color:#777;

}

/* Dashboard */

.dashboard{

    width:92%;
    margin:40px auto;

}

.dashboard h2{

    color:#1e3c72;
    margin-bottom:25px;

}

.cards{

    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(260px,1fr));
    gap:25px;

}

.card{

    background:white;
    border-radius:12px;
    padding:30px;
    text-align:center;
    box-shadow:0 5px 18px rgba(0,0,0,.15);
    transition:.3s;

}

.card:hover{

    transform:translateY(-8px);
    box-shadow:0 15px 30px rgba(0,0,0,.18);

}

.card:nth-child(1){

    border-top:6px solid #3498db;

}

.card:nth-child(2){

    border-top:6px solid #27ae60;

}

.card:nth-child(3){

    border-top:6px solid #f39c12;

}

.card:nth-child(4){

    border-top:6px solid #e74c3c;

}

.card h3{

    color:#2c3e50;
    margin-bottom:15px;
    font-size:24px;

}

.card p{

    color:#666;
    line-height:25px;
    margin-bottom:25px;

}

.card a{

    text-decoration:none;
    color:white;
    background:#2a5298;
    padding:12px 28px;
    border-radius:6px;
    display:inline-block;
    transition:.3s;

}

.card a:hover{

    background:#1e3c72;

}

.logout{

    background:#e74c3c !important;

}

.logout:hover{

    background:#c0392b !important;

}

/* Footer */

.footer{

    margin-top:50px;
    background:#1e3c72;
    color:white;
    text-align:center;
    padding:18px;

}

@media(max-width:900px){

.stats{

grid-template-columns:repeat(2,1fr);

}

}

@media(max-width:600px){

.header{

flex-direction:column;
height:auto;
padding:20px;

}

.stats{

grid-template-columns:1fr;

}
.success-msg{
    background:#d4edda;
    color:#155724;
    border:1px solid #c3e6cb;
    padding:15px;
    margin-bottom:20px;
    border-radius:8px;
    text-align:center;
    font-size:16px;
    font-weight:600;
}

}

</style>

</head>

<body>

<div class="header">

<div class="logo">
Library Management System
</div>

<div class="user">
Welcome, <b><%= user.getuName() %></b>
</div>

</div>
<div class="banner">

<%
String success = (String) session.getAttribute("success");
if(success != null){
%>

<div class="success-msg">
    <%= success %>
</div>

<%
session.removeAttribute("success");
}
%>

<h1>Welcome Back, <%= user.getuName() %>!</h1>

<p>
Browse books, keep track of your issued books, update your profile,
and enjoy a seamless library experience.
</p>

</div>


<div class="dashboard">

<h2>Quick Access</h2>

<div class="cards">

<div class="card">

<h3><i class="fa-solid fa-book"></i> Browse Books</h3>

<p>
View all books available in the library and search your favourite titles.
</p>

<a href="ViewUserBooks">
Browse Books
</a>

</div>

<div class="card">
<h3><i class="fa-solid fa-book-open-reader"></i> My Issued Books</h3>
<p>
Check the books issued to you along with issue date and due date.
</p>
<a href="ViewMyIssuedBook">
View Books
</a>
</div>

<div class="card">

   <h3><i class="fa-solid fa-user"></i> My Profile</h3>

    <p>
        View and update your personal information whenever required.
    </p>

    <a class="btn" href="userProfile.jsp">
        My Profile
    </a>

</div>

<div class="card">


<h3><i class="fa-solid fa-right-from-bracket"></i> Logout</h3>

<p>
Safely logout from the Library Management System.
</p>

<a class="logout" href="logout">
Logout
</a>

</div>

</div>

</div>

<div class="footer">

Developed using Java | JSP | Servlets | JDBC | MySQL

<br><br>

© 2026 Library Management System

</div>

</body>
</html>
