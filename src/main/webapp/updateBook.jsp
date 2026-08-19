<%@page import="com.library.dao.Booksdao"%>
<%@page import="com.library.dao.imp.BooksdaoImp"%>
<%@page import="com.library.dto.Books"%>

<%

int bookId = Integer.parseInt(request.getParameter("bookId"));

Booksdao bdao = new BooksdaoImp();

Books book = bdao.getbyid(bookId);

%>


<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Update Book</title>


<style>

body{
    background:#eef3f9;
    font-family:'Segoe UI',sans-serif;
}


.container{

    width:600px;
    margin:50px auto;
    background:white;
    padding:30px;
    border-radius:15px;
    box-shadow:0 8px 20px rgba(0,0,0,.15);

}


h2{

    text-align:center;
    color:#1e3c72;
    margin-bottom:25px;

}


label{

    font-weight:bold;
    color:#1e3c72;
    display:block;
    margin-bottom:8px;

}


input{

    width:100%;
    padding:12px;
    margin-bottom:20px;
    border:1px solid #ccc;
    border-radius:6px;

}


button{

    width:100%;
    background:#27ae60;
    color:white;
    border:none;
    padding:13px;
    font-size:17px;
    border-radius:6px;
    cursor:pointer;

}


button:hover{

    background:#219150;

}


.back{

    display:block;
    text-align:center;
    margin-top:20px;
    text-decoration:none;
    color:#1e3c72;

}

</style>


</head>


<body>


<div class="container">


<h2>Update Book</h2>


<form action="UpdateBook" method="post">


<input type="hidden"
name="bookId"
value="<%=book.getBookId()%>">



<label>Book Title</label>

<input type="text"
name="title"
value="<%=book.getTitle()%>"
required>



<label>Author ID</label>

<input type="number"
name="authorId"
value="<%=book.getAuthorId()%>"
required>



<label>Category ID</label>

<input type="number"
name="categoryId"
value="<%=book.getCategoryId()%>"
required>



<label>Publisher ID</label>

<input type="number"
name="publisherId"
value="<%=book.getPublisherId()%>"
required>



<label>Publish Year</label>

<input type="number"
name="publishYear"
value="<%=book.getPublishYear()%>"
required>



<label>Language</label>

<input type="text"
name="language"
value="<%=book.getLanguage()%>"
required>



<label>Price</label>

<input type="text"
name="price"
value="<%=book.getPrice()%>"
required>



<button type="submit">
Update Book
</button>


</form>



<a href="ViewBook" class="back">
Back to Books
</a>



</div>


</body>

</html>