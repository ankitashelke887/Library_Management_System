<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Issue Book</title>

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

input, select{
    width:100%;
    padding:10px;
    border:1px solid #ccc;
    border-radius:5px;
    font-size:15px;
}

input:focus,
select:focus{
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

<h2>Issue Book</h2>

<%
String error = (String)request.getAttribute("error");

if(error != null){
%>

<div class="error">
<%=error %>
</div>

<%
}
%>

<form action="AddIssuedBook" method="post">

<label>User ID</label>
<input type="number"
       name="userId"
       placeholder="Enter User ID"
       required>

<label>Book Copy ID</label>
<input type="number"
       name="copyId"
       placeholder="Enter Book Copy ID"
       required>

<label>Issue Date</label>
<input type="date"
       name="issueDate"
       required>

<label>Due Date</label>
<input type="date"
       name="dueDate"
       required>

<label>Status</label>

<select name="status" required>

    <option value="">--Select Status--</option>

    <option value="Issued">Issued</option>

</select>

<button type="submit">Issue Book</button>

</form>

</div>

</body>
</html>