<%@page import="java.util.List"%>
<%@page import="com.library.dto.Admin"%>
<%@page import="com.library.dao.Booksdao"%>
<%@page import="com.library.dao.Userdao"%>
<%@page import="com.library.dao.IssuedBooksdao"%>
<%@page import="com.library.dao.imp.BooksdaoImp"%>
<%@page import="com.library.dao.imp.UserdaoImp"%>
<%@page import="com.library.dao.imp.IssuedBooksdaoImp"%>
<%@page import="com.library.dao.Bookcopiesdao"%>
<%@page import="com.library.dao.imp.BookcopiesdaoImp"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>


<%

Admin admin = (Admin)session.getAttribute("admin");


Booksdao bdao = new BooksdaoImp();
Userdao udao = new UserdaoImp();
IssuedBooksdao idao = new IssuedBooksdaoImp();
Bookcopiesdao bcdao = new BookcopiesdaoImp();

int totalBooks = bdao.getallbooks().size();

int totalUsers = udao.getallusers().size();

int issuedBooks = idao.getallibooks().size();

int availableBooks = bcdao.getAvailableBookCopiesCount();


// calculating overdue books
// we will connect this properly after IssuedBooks logic


%>


<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Admin Dashboard</title>


<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Arial,Helvetica,sans-serif;
}


body{

background:#f4f6f9;

display:flex;

}


/* Sidebar */

.sidebar{

width:240px;

height:100vh;

background:#1e293b;

position:fixed;

color:white;

}


.sidebar h2{

padding:25px;

text-align:center;

border-bottom:1px solid rgba(255,255,255,.1);

}



.sidebar ul{

list-style:none;

padding-top:20px;

}



.sidebar li{

padding:15px 25px;

}



.sidebar li:hover{

background:#334155;

}



.sidebar a{

text-decoration:none;

color:white;

display:block;

}




/* Main */

.main{

margin-left:240px;

width:calc(100% - 240px);

padding:30px;

}




.header{

display:flex;

justify-content:space-between;

align-items:center;

margin-bottom:30px;

}


.header h1{

color:#1e293b;

}


.profile{
    position:relative;
    display:inline-block;
}

.profile-btn{
    background:#2563eb;
    color:white;
    border:none;
    padding:10px 18px;
    border-radius:8px;
    cursor:pointer;
    font-size:15px;
    font-weight:bold;
}

.profile-btn:hover{
    background:#1d4ed8;
}

.profile-menu{
    display:none;
    position:absolute;
    right:0;
    top:50px;
    background:white;
    min-width:190px;
    border-radius:8px;
    box-shadow:0 4px 12px rgba(0,0,0,.2);
    overflow:hidden;
    z-index:1000;
}

.profile-menu a{
    display:block;
    padding:12px 15px;
    text-decoration:none;
    color:#333;
    transition:.3s;
}

.profile-menu a:hover{
    background:#f1f5f9;
}

.profile-menu.show{
    display:block;
}



/* Cards */

.cards{

display:grid;

grid-template-columns:repeat(auto-fit,minmax(220px,1fr));

gap:20px;

}



.card{

background:white;

padding:25px;

border-radius:12px;

box-shadow:0 3px 8px rgba(0,0,0,.1);

}



.card h3{

color:#64748b;

margin-bottom:10px;

}



.card h1{

color:#2563eb;

font-size:32px;

}



/* Table */

.section{

margin-top:30px;

background:white;

padding:20px;

border-radius:12px;

box-shadow:0 3px 8px rgba(0,0,0,.1);

}


table{

width:100%;

border-collapse:collapse;

}


th{

background:#2563eb;

color:white;

padding:12px;

}


td{

padding:12px;

border-bottom:1px solid #ddd;

text-align:center;

}


</style>


</head>



<body>



<div class="sidebar">


<h2>
📚 LibAdmin
</h2>


<ul>
<li>
<a href="admindashboard.jsp">
Dashboard
</a>
</li>


<li>
<a href="ViewBook">
Books
</a>
</li>


<li>
<a href="ViewAuthor">
Authors
</a>
</li>


<li>
<a href="ViewCategory">
Categories
</a>
</li>


<li>
<a href="ViewPublisher">
Publishers
</a>
</li>


<li>
<a href="ViewBookCopies">
Book Copies
</a>
</li>


<li>
<a href="ViewUser">
Users
</a>
</li>


<li>
<a href="ViewIssuedBook">Issued Books</a>
</li>

<li>
<a href="logout">Logout</a></li>
</ul>


</div>



<div class="main">

<%
String success = (String) request.getAttribute("success");

if(success != null){
%>

<div style="background:#d4edda;
            color:#155724;
            border:1px solid #c3e6cb;
            padding:12px;
            margin-bottom:20px;
            border-radius:6px;
            text-align:center;
            font-weight:bold;">
    <%= success %>
</div>

<%
}
%>

<div class="header">


<div>

<h1>
Dashboard Overview
</h1>


<p>
Welcome back Admin
</p>

</div>


<div class="profile">

<%
if(admin!=null){
%>

<button class="profile-btn" onclick="toggleMenu()">
    👤 <%=admin.getName()%> ▼
</button>

<div class="profile-menu" id="profileMenu">

    <a href="adminProfile.jsp">
    👤 My Profile
</a>

<a href="logout">
    🚪 Logout
</a>

</div>

<%
}
%>

</div>


</div>





<div class="cards">



<div class="card">

<h3>
Total Books
</h3>

<h1>
<%=totalBooks%>
</h1>

</div>




<div class="card">

<h3>
Active Members
</h3>

<h1>
<%=totalUsers%>
</h1>

</div>





<div class="card">

<h3>
Issued Books
</h3>

<h1>
<%=issuedBooks%>
</h1>

</div>





<div class="card">

<h3>
Available Books
</h3>

<h1>
<%=availableBooks%>
</h1>

</div>


</div>





<div class="section">


<h2>
Library Management
</h2>


<table>


<tr>

<th>Module</th>

<th>Action</th>

</tr>



<tr>

<td>
Manage Books
</td>

<td>
<a href="ViewBook">
Open
</a>
</td>

</tr>



<tr>

<td>
Manage Users
</td>
<td>
<a href="ViewUser">
Open
</a>
</td>

</tr>



<tr>

<td>
Manage Issued Books
</td>

<td>
<a href="ViewIssuedBook">
Open
</a>
</td>

</tr>



</table>


</div>




</div>


<script>

function toggleMenu(){

    document.getElementById("profileMenu").classList.toggle("show");

}

window.onclick=function(event){

    if(!event.target.matches('.profile-btn')){

        var dropdown=document.getElementById("profileMenu");

        if(dropdown.classList.contains("show")){

            dropdown.classList.remove("show");

        }

    }

}

</script>

</body>

</html>