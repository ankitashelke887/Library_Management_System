<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Update Book Copy</title>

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
    background:#16a34a;
    color:white;
    border:none;
    border-radius:5px;
    font-size:16px;
    cursor:pointer;

}


button:hover{

    background:#15803d;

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


<h2>Update Book Copy</h2>


<%

String error=(String)request.getAttribute("error");

if(error!=null){

%>

<div class="error">
<%=error%>
</div>

<%

}

%>



<form action="UpdateBookCopies" method="post">


<input type="hidden" 
       name="copyId"
       value="<%=request.getParameter("copyId")%>">



<label>Book ID</label>

<input type="number"
       name="bookId"
       value="<%=request.getParameter("bookId")%>"
       required>



<label>Location</label>

<input type="text"
       name="location"
       value="<%=request.getParameter("location")%>"
       required>



<label>Status</label>


<select name="status" required>


<option value="Available"
<%= "Available".equals(request.getParameter("status")) ? "selected" : "" %>>
Available
</option>


<option value="Issued"
<%= "Issued".equals(request.getParameter("status")) ? "selected" : "" %>>
Issued
</option>


<option value="Lost"
<%= "Lost".equals(request.getParameter("status")) ? "selected" : "" %>>
Lost
</option>


<option value="Damaged"
<%= "Damaged".equals(request.getParameter("status")) ? "selected" : "" %>>
Damaged
</option>


</select>



<button type="submit">
Update Book Copy
</button>


</form>


</div>


</body>

</html>