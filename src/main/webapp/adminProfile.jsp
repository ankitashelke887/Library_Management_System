<%@page import="com.library.dto.Admin"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%
Admin admin = (Admin) session.getAttribute("admin");

if(admin == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Profile</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,Helvetica,sans-serif;
}

body{
    background:#f4f6f9;
}

.container{
    width:450px;
    margin:50px auto;
    background:white;
    padding:30px;
    border-radius:12px;
    box-shadow:0 4px 12px rgba(0,0,0,.15);
}

h2{
    text-align:center;
    color:#2563eb;
    margin-bottom:25px;
}

label{
    display:block;
    margin-top:15px;
    margin-bottom:5px;
    font-weight:bold;
}

input{
    width:100%;
    padding:10px;
    border:1px solid #ccc;
    border-radius:6px;
    font-size:15px;
}

button{
    width:100%;
    margin-top:25px;
    padding:12px;
    background:#2563eb;
    color:white;
    border:none;
    border-radius:6px;
    cursor:pointer;
    font-size:16px;
}

button:hover{
    background:#1d4ed8;
}

.back{
    margin-top:20px;
    text-align:center;
}

.back a{
    text-decoration:none;
    color:#2563eb;
    font-weight:bold;
}

.success{
    background:#d4edda;
    color:#155724;
    border:1px solid #c3e6cb;
    padding:12px;
    border-radius:6px;
    margin-bottom:20px;
    text-align:center;
    font-weight:bold;
}

.error{
    background:#f8d7da;
    color:#721c24;
    border:1px solid #f5c6cb;
    padding:12px;
    border-radius:6px;
    margin-bottom:20px;
    text-align:center;
    font-weight:bold;
}

</style>

</head>

<body>

<div class="container">

<%
String success = (String) session.getAttribute("success");

if(success != null){
%>

<div class="success">
    <%=success%>
</div>

<%
session.removeAttribute("success");
}
%>

<%
String error = (String) request.getAttribute("error");

if(error != null){
%>

<div class="error">
    <%=error%>
</div>

<%
}
%>

<h2>My Profile</h2>

<form action="UpdateAdminProfile" method="post">

<input type="hidden"
name="adminId"
value="<%=admin.getAdminId()%>">

<label>Name</label>

<input type="text"
name="name"
value="<%=admin.getName()%>"
required>

<label>Email</label>

<input type="email"
name="email"
value="<%=admin.getEmail()%>"
required>

<label>Phone</label>

<input type="text"
name="phone"
value="<%=admin.getPhone()%>"
required>

<label>New Password (Optional)</label>

<input type="password"
name="password"
placeholder="Leave blank to keep current password">

<button type="submit">
Update Profile
</button>

</form>

<div class="back">
    <a href="admindashboard.jsp">← Back to Dashboard</a>
</div>

</div>

</body>
</html>