<%@page import="java.util.List"%>
<%@page import="com.library.dto.Authors"%>
<%@ page session="true" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
List<Authors> authors = (List<Authors>)request.getAttribute("authors");

%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Authors</title>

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
    color:white;
    position:fixed;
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
    color:white;
    text-decoration:none;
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
    margin-bottom:25px;
}

.header h1{
    color:#1e293b;
}


/* Add Button */

.add-btn{
    background:#2563eb;
    color:white;
    padding:12px 20px;
    border-radius:6px;
    text-decoration:none;
}

.add-btn:hover{
    background:#1d4ed8;
}


/* Table */

.table-card{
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
    text-align:center;
    border-bottom:1px solid #ddd;
}

tr:hover{
    background:#f8fafc;
}


/* Buttons */

.update{
    background:#16a34a;
    color:white;
    padding:8px 15px;
    border:none;
    border-radius:5px;
    cursor:pointer;
}

.update:hover{
    background:#15803d;
}


.delete{
    background:#dc2626;
    color:white;
    padding:8px 15px;
    border:none;
    border-radius:5px;
    cursor:pointer;
}

.delete:hover{
    background:#b91c1c;
}


/* Messages */

.success{
    background:#d4edda;
    color:#155724;
    padding:12px;
    margin-bottom:20px;
    border-radius:6px;
    text-align:center;
}

.error{
    background:#f8d7da;
    color:#721c24;
    padding:12px;
    margin-bottom:20px;
    border-radius:6px;
    text-align:center;
}

</style>

</head>


<body>


<div class="sidebar">

<h2>📚 LibAdmin</h2>

<ul>

<li><a href="admindashboard.jsp">Dashboard</a></li>

<li><a href="ViewBook">Books</a></li>

<li><a href="ViewAuthor">Authors</a></li>

<li><a href="ViewCategory">Categories</a></li>

<li><a href="ViewPublisher">Publishers</a></li>

<li><a href="ViewBookCopies">Book Copies</a></li>

<li><a href="ViewUser">Users</a></li>

<li><a href="ViewIssuedBook">Issued Books</a></li>

<li><a href="logout">Logout</a></li>

</ul>

</div>



<div class="main">


<!-- Success and Error Messages -->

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



String error = (String) session.getAttribute("error");

if(error != null){

%>

<div class="error">
    <%=error%>
</div>

<%

session.removeAttribute("error");

}

%>



<div class="header">

<h1>Manage Authors</h1>


<a href="addAuthor.jsp" class="add-btn">
+ Add New Author
</a>


</div>




<div class="table-card">


<table>


<tr>

<th>ID</th>
<th>Name</th>
<th>Country</th>
<th>Email</th>
<th>Bio</th>
<th>Update</th>
<th>Delete</th>

</tr>



<%

if(authors != null && !authors.isEmpty()){


for(Authors a : authors){

%>


<tr>


<td>
<%=a.getAuthorId()%>
</td>


<td>
<%=a.getAuthorName()%>
</td>


<td>
<%=a.getCountry()%>
</td>


<td>
<%=a.getEmail()%>
</td>


<td>
<%=a.getBio()%>
</td>


<td>

<form action="updateAuthor.jsp" method="post">

<input type="hidden"
       name="authorId"
       value="<%=a.getAuthorId()%>">

<input type="hidden"
       name="authorName"
       value="<%=a.getAuthorName()%>">

<input type="hidden"
       name="country"
       value="<%=a.getCountry()%>">

<input type="hidden"
       name="email"
       value="<%=a.getEmail()%>">

<input type="hidden"
       name="bio"
       value="<%=a.getBio()%>">


<button class="update" type="submit">
Update
</button>

</form>

</td>



<td>

<form action="DeleteAuthor" method="post">

<input type="hidden"
name="authorId"
value="<%=a.getAuthorId()%>">


<button class="delete" type="submit">
Delete
</button>


</form>

</td>



</tr>


<%

}


}

else{


%>


<tr>

<td colspan="7" style="padding:20px;font-weight:bold;">
No Authors Available
</td>

</tr>


<%

}

%>



</table>


</div>


</div>


</body>
</html>