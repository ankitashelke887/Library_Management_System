<%@page import="com.library.dto.Authors"%>

<!DOCTYPE html>
<html>

<head>

<title>Update Author</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, sans-serif;
}


body{

    background:#f4f6f9;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;

}


.container{

    width:450px;
    background:white;
    padding:30px;
    border-radius:12px;
    box-shadow:0px 5px 15px rgba(0,0,0,0.2);

}


h2{

    text-align:center;
    margin-bottom:25px;
    color:#1e293b;

}


label{

    font-weight:bold;
    display:block;
    margin-bottom:7px;

}


input,textarea{

    width:100%;
    padding:12px;
    margin-bottom:18px;
    border:1px solid #ccc;
    border-radius:6px;
    font-size:15px;

}


textarea{

    height:100px;
    resize:none;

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


</style>

</head>


<body>


<div class="container">


<h2>Update Author</h2>


<form action="UpdateAuthor" method="post">


<input type="hidden"
name="authorId"
value="<%=request.getParameter("authorId")%>">



<label>Name</label>

<input type="text"
name="authorName"
value="<%=request.getParameter("authorName")%>"
required>



<label>Country</label>

<input type="text"
name="country"
value="<%=request.getParameter("country")%>"
required>



<label>Email</label>

<input type="email"
name="email"
value="<%=request.getParameter("email")%>"
required>



<label>Bio</label>

<textarea name="bio"><%=request.getParameter("bio")%></textarea>



<button type="submit">
Update Author
</button>


</form>


</div>


</body>

</html>