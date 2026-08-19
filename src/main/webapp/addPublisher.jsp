<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Publisher</title>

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
    margin:50px auto;
    background:#fff;
    padding:30px;
    border-radius:10px;
    box-shadow:0 5px 15px rgba(0,0,0,0.2);
}

h2{
    text-align:center;
    margin-bottom:25px;
    color:#2c3e50;
}

label{
    display:block;
    margin-top:15px;
    margin-bottom:5px;
    font-weight:bold;
    color:#333;
}

input, textarea{
    width:100%;
    padding:10px;
    border:1px solid #ccc;
    border-radius:5px;
    font-size:15px;
}

textarea{
    resize:none;
    height:90px;
}

input:focus,
textarea:focus{
    outline:none;
    border-color:#007bff;
}

button{
    width:100%;
    margin-top:25px;
    padding:12px;
    background:#007bff;
    color:white;
    border:none;
    border-radius:5px;
    font-size:16px;
    cursor:pointer;
    transition:0.3s;
}

button:hover{
    background:#0056b3;
}

.error{
    background:#ffebee;
    color:#c62828;
    padding:10px;
    border-radius:5px;
    text-align:center;
    margin-bottom:15px;
}
</style>

</head>
<body>

<div class="container">

<h2>Add Publisher</h2>

<%
String error=(String)request.getAttribute("error");
if(error!=null){
%>

<div class="error">
<%=error %>
</div>

<%
}
%>

<form action="AddPublisher" method="post">

<label>Publisher Name</label>
<input type="text" name="name" placeholder="Enter Publisher Name" required>

<label>Email</label>
<input type="email" name="email" placeholder="Enter Email" required>

<label>Phone Number</label>
<input type="text" name="phone"
       pattern="[0-9]{10}"
       maxlength="10"
       placeholder="Enter Phone Number"
       required>

<label>Address</label>
<textarea name="address" placeholder="Enter Address" required></textarea>

<button type="submit">Add Publisher</button>

</form>

</div>

</body>
</html>