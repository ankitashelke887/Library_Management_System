<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add User</title>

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

.container{
    width:450px;
    margin:40px auto;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 0 10px rgba(0,0,0,0.2);
}

h2{
    text-align:center;
    margin-bottom:20px;
    color:#2c3e50;
}

label{
    display:block;
    margin-top:15px;
    font-weight:bold;
}

input,textarea{
    width:100%;
    padding:10px;
    margin-top:5px;
    border:1px solid #ccc;
    border-radius:5px;
    font-size:15px;
}

textarea{
    resize:none;
}

.btn{
    width:100%;
    margin-top:25px;
    padding:12px;
    background:#0d6efd;
    color:white;
    border:none;
    border-radius:5px;
    font-size:16px;
    cursor:pointer;
}

.btn:hover{
    background:#0b5ed7;
}

.back{
    display:block;
    text-align:center;
    margin-top:15px;
    text-decoration:none;
    color:#0d6efd;
}

.success{
    color:green;
    text-align:center;
    margin-bottom:15px;
}

.error{
    color:red;
    text-align:center;
    margin-bottom:15px;
}

</style>
</head>

<body>

<div class="container">

<h2>Add New User</h2>

<%
String success = (String)request.getAttribute("success");
String error = (String)request.getAttribute("error");

if(success != null){
%>
<p class="success"><%=success %></p>
<%
}

if(error != null){
%>
<p class="error"><%=error %></p>
<%
}
%>

<form action="AddUser" method="post">

<label>Full Name</label>
<input type="text" name="name" placeholder="Enter full name" required>

<label>Email</label>
<input type="email" name="email" placeholder="Enter email" required>

<label>Phone Number</label>
<input type="text" name="phone" placeholder="Enter phone number" required>

<label>Address</label>
<textarea name="address" rows="3" placeholder="Enter address" required></textarea>

<label>Password</label>
<input type="password" name="password" placeholder="Enter password" required>

<button type="submit" class="btn">Add User</button>

</form>

<a href="ViewUser" class="back">← Back to Users</a>

</div>

</body>
</html>