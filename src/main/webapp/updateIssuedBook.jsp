<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
String issueId = request.getParameter("issueId");
String userId = request.getParameter("userId");
String copyId = request.getParameter("copyId");
String issueDate = request.getParameter("issueDate");
String dueDate = request.getParameter("dueDate");
String status = request.getParameter("status");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Return Book</title>

<style>

body{
    font-family:Arial,Helvetica,sans-serif;
    background:#f4f6f9;
}

.container{
    width:500px;
    margin:40px auto;
    background:white;
    padding:25px;
    border-radius:10px;
    box-shadow:0 0 10px rgba(0,0,0,0.2);
}

h2{
    text-align:center;
    color:#2563eb;
    margin-bottom:20px;
}

label{
    display:block;
    margin-top:15px;
    font-weight:bold;
}

input,select{
    width:100%;
    padding:10px;
    margin-top:5px;
    border:1px solid #ccc;
    border-radius:5px;
}

button{
    width:100%;
    margin-top:25px;
    padding:12px;
    background:#16a34a;
    color:white;
    border:none;
    border-radius:5px;
    cursor:pointer;
    font-size:16px;
}

button:hover{
    background:#15803d;
}

</style>

</head>
<body>

<div class="container">

<h2>Return Book</h2>

<form action="UpdateIssuedBook" method="post">

<input type="hidden" name="issueId" value="<%=issueId%>">

<label>User ID</label>
<input type="number" name="userId" value="<%=userId%>" readonly>

<label>Copy ID</label>
<input type="number" name="copyId" value="<%=copyId%>" readonly>

<label>Issue Date</label>
<input type="date" name="issueDate" value="<%=issueDate%>" readonly>

<label>Due Date</label>
<input type="date" name="dueDate" value="<%=dueDate%>" readonly>

<label>Status</label>
<select name="status">
    <option value="Returned">Returned</option>
</select>

<button type="submit">Return Book</button>

</form>

</div>

</body>
</html>S