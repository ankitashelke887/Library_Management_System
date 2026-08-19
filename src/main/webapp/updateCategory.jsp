<%@page import="com.library.dto.Categories"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%

int categoryId = Integer.parseInt(request.getParameter("categoryId"));
String cName = request.getParameter("cName");
String description = request.getParameter("description");

%>


<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Update Category</title>


<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{

    background:#f4f6f9;

}


.container{

    width:600px;
    margin:50px auto;
    background:white;
    padding:30px;
    border-radius:12px;
    box-shadow:0 5px 15px rgba(0,0,0,.15);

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


input,textarea{

    width:100%;
    padding:12px;
    margin-bottom:20px;
    border:1px solid #ccc;
    border-radius:6px;

}


button{

    width:100%;
    background:#16a34a;
    color:white;
    padding:12px;
    border:none;
    border-radius:6px;
    font-size:16px;
    cursor:pointer;

}


button:hover{

    background:#15803d;

}


.back{

    display:block;
    text-align:center;
    margin-top:20px;
    text-decoration:none;
    color:#2563eb;

}


</style>


</head>


<body>


<div class="container">


<h2>
Update Category
</h2>



<form action="UpdateCategory" method="post">


<input type="hidden"
name="categoryId"
value="<%=categoryId%>">



<label>
Category Name
</label>


<input type="text"
name="cName"
value="<%=cName%>"
required>



<label>
Description
</label>


<textarea name="description"
rows="4"
required><%=description%></textarea>



<button type="submit">
Update Category
</button>


</form>



<a href="ViewCategory" class="back">
Back to Categories
</a>



</div>


</body>

</html>