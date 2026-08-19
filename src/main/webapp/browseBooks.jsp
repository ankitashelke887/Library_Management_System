<%@page import="java.util.List"%>
<%@page import="com.library.dto.Users"%>
<%@page import="com.library.dto.Books"%>
<%@page import="com.library.dao.imp.AuthorsdaoImp"%>
<%@page import="com.library.dao.imp.CategoriesdaoImp"%>
<%@page import="com.library.dao.imp.PublishersdaoImp"%>
<%@page import="com.library.dto.Authors"%>
<%@page import="com.library.dto.Categories"%>
<%@page import="com.library.dto.Publishers"%>
<%@page session="true"%>

<%

Users user = (Users) session.getAttribute("user");

if(user == null){
    response.sendRedirect("login.jsp");
    return;
}

List<Books> books = (List<Books>) request.getAttribute("books");

AuthorsdaoImp adao = new AuthorsdaoImp();
CategoriesdaoImp cdao = new CategoriesdaoImp();
PublishersdaoImp pdao = new PublishersdaoImp();

%>


<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<title>Browse Books</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    background:#eef3f8;
}

.header{
    background:linear-gradient(135deg,#1e3c72,#2a5298);
    color:white;
    padding:18px 40px;
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.header h2{
    font-size:30px;
}


.container{
    width:95%;
    margin:35px auto;
}


.search-box{

    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:25px;

}


.search-box h1{
    color:#1e3c72;
}


.search-form{
    display:flex;
    gap:10px;
}


.search-form input{

    width:320px;
    padding:12px;
    border:1px solid #ccc;
    border-radius:6px;
    font-size:15px;

}


.search-form button{

    background:#2a5298;
    color:white;
    border:none;
    padding:12px 20px;
    border-radius:6px;
    cursor:pointer;

}


.search-form button:hover{

    background:#163b73;

}


table{

    width:100%;
    border-collapse:collapse;
    background:white;
    box-shadow:0 5px 18px rgba(0,0,0,.1);

}


th{

    background:#2a5298;
    color:white;
    padding:14px;

}


td{

    padding:14px;
    text-align:center;
    border-bottom:1px solid #ddd;

}


tr:hover{

    background:#f5f8ff;

}


.price{

    color:green;
    font-weight:bold;

}


.back{

    margin-top:30px;
    text-align:center;

}


.back a{

    text-decoration:none;
    background:#2a5298;
    color:white;
    padding:12px 28px;
    border-radius:6px;

}


</style>

</head>


<body>


<div class="header">

<h2>Library Management System</h2>

<h3>Welcome, <%=user.getuName()%></h3>

</div>



<div class="container">


<div class="search-box">


<h1>Browse Books</h1>


<form class="search-form" action="<%=request.getContextPath()%>/SearchBook" method="get">

<input 
type="text"
name="search"
placeholder="Search by book title..."
value="<%=request.getParameter("search")!=null ? request.getParameter("search") : ""%>">


<button type="submit">
Search
</button>


</form>


</div>



<table>


<tr>

<th>Book ID</th>
<th>Title</th>
<th>Author</th>
<th>Category</th>
<th>Publisher</th>
<th>Year</th>
<th>Language</th>
<th>Price</th>

</tr>



<%

if(books != null && !books.isEmpty()){


for(Books b : books){


Authors author = adao.getbyid(b.getAuthorId());

Categories category = cdao.getbyid(b.getCategoryId());

Publishers publisher = pdao.getbyid(b.getPublisherId());


%>



<tr>


<td><%=b.getBookId()%></td>


<td><%=b.getTitle()%></td>


<td>
<%=author!=null ? author.getAuthorName():"N/A"%>
</td>


<td>
<%=category!=null ? category.getcName():"N/A"%>
</td>


<td>
<%=publisher!=null ? publisher.getpName():"N/A"%>
</td>


<td>
<%=b.getPublishYear()%>
</td>


<td>
<%=b.getLanguage()%>
</td>


<td class="price">
₹ <%=String.format("%.2f",b.getPrice())%>
</td>


</tr>



<%

}

}else{

%>


<tr>

<td colspan="8" style="padding:30px;color:red;font-size:18px;">

No Books Available

</td>

</tr>


<%

}

%>


</table>



<div class="back">

<a href="userdashboard.jsp">
Back to Dashboard
</a>

</div>



</div>


</body>
</html>