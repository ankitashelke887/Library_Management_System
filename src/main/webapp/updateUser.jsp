<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
int userId = Integer.parseInt(request.getParameter("userId"));
String uName = request.getParameter("uName");
String email = request.getParameter("email");
String uPhone = request.getParameter("uPhone");
String address = request.getParameter("address");
String password = request.getParameter("password");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update User</title>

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
    justify-content:center;
    align-items:center;
    height:100vh;
}

.container{
    width:450px;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 3px 10px rgba(0,0,0,.15);
}

h2{
    text-align:center;
    color:#1e293b;
    margin-bottom:20px;
}

label{
    display:block;
    margin-top:12px;
    font-weight:bold;
}

input, textarea{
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
    margin-top:20px;
    padding:12px;
    background:#16a34a;
    color:white;
    border:none;
    border-radius:5px;
    cursor:pointer;
    font-size:16px;
}

.btn:hover{
    background:#15803d;
}

.back{
    display:block;
    text-align:center;
    margin-top:15px;
    text-decoration:none;
    color:#2563eb;
}

</style>

</head>
<body>

<div class="container">

<h2>Update User</h2>

<form action="UpdateUser" method="post">

<input type="hidden" name="userId" value="<%=userId%>">

<label>Name</label>
<input type="text" name="uName" value="<%=uName%>" required>

<label>Email</label>
<input type="email" name="email" value="<%=email%>" required>

<label>Phone</label>
<input type="text" name="uPhone" value="<%=uPhone%>" required>

<label>Address</label>
<textarea name="address" rows="3" required><%=address%></textarea>

<label>Password</label>
<input type="password" name="password" value="<%=password%>" required>

<button type="submit" class="btn">Update User</button>

</form>

<a href="ViewUser" class="back">← Back to Users</a>

</div>

</body>
</html>