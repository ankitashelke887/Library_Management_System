```jsp
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.library.dto.IssuedBooks" %>

<%
List<IssuedBooks> issuedBooks =
(List<IssuedBooks>) request.getAttribute("issuedBooks");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>My Issued Books</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, sans-serif;
}

body{
    background:#f4f6f9;
}

.container{
    width:90%;
    margin:40px auto;
}

h1{
    text-align:center;
    color:#333;
    margin-bottom:30px;
}

.table-box{
    background:white;
    padding:20px;
    border-radius:10px;
    box-shadow:0 4px 10px rgba(0,0,0,0.1);
}

table{
    width:100%;
    border-collapse:collapse;
}

th{
    background:#2c3e50;
    color:white;
    padding:12px;
}

td{
    padding:12px;
    text-align:center;
    border-bottom:1px solid #ddd;
}

tr:hover{
    background:#f2f2f2;
}

.status{
    padding:6px 12px;
    border-radius:20px;
    background:#27ae60;
    color:white;
}

.empty{
    text-align:center;
    padding:20px;
    color:red;
    font-size:18px;
}

.back-btn{
    display:inline-block;
    margin-top:20px;
    padding:10px 20px;
    background:#3498db;
    color:white;
    text-decoration:none;
    border-radius:5px;
}

</style>

</head>

<body>

<div class="container">

<h1>📚 My Issued Books</h1>

<div class="table-box">

<table>

<tr>
    <th>Issue ID</th>
    <th>Book Name</th>
    <th>Issue Date</th>
    <th>Return Date</th>
    <th>Status</th>
</tr>


<%
if(issuedBooks != null && !issuedBooks.isEmpty()){

    for(IssuedBooks ib : issuedBooks){
%>

<tr>

<td><%= ib.getIssueId() %></td>

<td><%= ib.getBookName() %></td>

<td><%= ib.getIssueDate() %></td>

<td><%= ib.getReturnDate() %></td>

<td>
<span class="status">
<%= ib.getStatus() %>
</span>
</td>

</tr>


<%
    }

}else{
%>

<tr>
<td colspan="5" class="empty">
No Issued Books Available
</td>
</tr>

<%
}
%>


</table>

</div>


<a href="userdashboard.jsp" class="back-btn">
⬅ Back to Dashboard
</a>


</div>

</body>
</html>
```
