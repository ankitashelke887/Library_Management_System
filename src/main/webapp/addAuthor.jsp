<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Add Author</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, Helvetica, sans-serif;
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
    color:white;
    position:fixed;
}

.sidebar h2{
    text-align:center;
    padding:25px;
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

h1{
    color:#1e293b;
    margin-bottom:25px;
}

/* Form */

.form-card{
    background:white;
    width:600px;
    padding:30px;
    border-radius:12px;
    box-shadow:0 3px 10px rgba(0,0,0,.1);
}

.input-group{
    margin-bottom:18px;
}

label{
    display:block;
    margin-bottom:8px;
    font-weight:bold;
}

input,
textarea{
    width:100%;
    padding:12px;
    border:1px solid #ccc;
    border-radius:6px;
}

textarea{
    resize:vertical;
    height:100px;
}

button{
    width:100%;
    padding:12px;
    background:#2563eb;
    color:white;
    border:none;
    border-radius:6px;
    font-size:16px;
    cursor:pointer;
}

button:hover{
    background:#1d4ed8;
}

.success{
    color:green;
    margin-bottom:15px;
    font-weight:bold;
}

.error{
    color:red;
    margin-bottom:15px;
    font-weight:bold;
}

</style>

</head>

<body>

<div class="sidebar">

<h2>📚 Library</h2>

<ul>

<li><a href="admindashboard.jsp">Dashboard</a></li>

<li><a href="ViewBook">Books</a></li>

<li><a href="ViewAuthor">Authors</a></li>

<li><a href="categories.jsp">Categories</a></li>

<li><a href="publishers.jsp">Publishers</a></li>

<li><a href="users.jsp">Users</a></li>

<li><a href="issuedbooks.jsp">Issued Books</a></li>

<li><a href="logout">Logout</a></li>

</ul>

</div>

<div class="main">

<h1>Add New Author</h1>

<%

String success=(String)request.getAttribute("success");
String error=(String)request.getAttribute("error");

if(success!=null){

%>

<p class="success"><%=success%></p>

<%

}

if(error!=null){

%>

<p class="error"><%=error%></p>

<%

}

%>

<div class="form-card">

<form action="AddAuthor" method="post">

<div class="input-group">

<label>Author Name</label>

<input type="text" name="authorName" required>

</div>

<div class="input-group">

<label>Country</label>

<input type="text" name="country" required>

</div>

<div class="input-group">

<label>Email</label>

<input type="email" name="email" required>

</div>

<div class="input-group">

<label>Bio</label>

<textarea name="bio" required></textarea>

</div>

<button type="submit">

Add Author

</button>

</form>

</div>

</div>

</body>
</html>