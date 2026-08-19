<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Add Category</title>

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
justify-content:center;
align-items:center;
height:100vh;
}

.container{
background:white;
width:450px;
padding:30px;
border-radius:12px;
box-shadow:0 3px 8px rgba(0,0,0,.1);
}

h2{
text-align:center;
margin-bottom:25px;
color:#1e293b;
}

label{
display:block;
margin-bottom:8px;
font-weight:bold;
color:#374151;
}

input,
textarea{
width:100%;
padding:12px;
margin-bottom:20px;
border:1px solid #ccc;
border-radius:6px;
font-size:15px;
}

textarea{
resize:none;
height:120px;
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

.back{
display:block;
text-align:center;
margin-top:15px;
text-decoration:none;
color:#2563eb;
font-weight:bold;
}

.success{
background:#d4edda;
color:#155724;
padding:10px;
margin-bottom:15px;
border-radius:6px;
text-align:center;
}

.error{
background:#f8d7da;
color:#721c24;
padding:10px;
margin-bottom:15px;
border-radius:6px;
text-align:center;
}

</style>

</head>

<body>

<div class="container">

<h2>Add New Category</h2>

<%
String success=(String)request.getAttribute("success");

if(success!=null){
%>

<div class="success">
<%=success%>
</div>

<%
}

String error=(String)request.getAttribute("error");

if(error!=null){
%>

<div class="error">
<%=error%>
</div>

<%
}
%>

<form action="AddCategory" method="post">

<label>Category Name</label>

<input
type="text"
name="categoryName"
placeholder="Enter Category Name"
required>

<label>Description</label>

<textarea
name="description"
placeholder="Enter Description"
required></textarea>

<button type="submit">
Add Category
</button>

</form>

<a href="ViewCategory" class="back">
← Back to Categories
</a>

</div>

</body>

</html>