<!DOCTYPE html>
<html>

<head>

<title>Add Book</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, Helvetica, sans-serif;
}


body{

    background:#f4f6f9;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;

}


.container{

    width:500px;
    background:white;
    padding:35px;
    border-radius:12px;
    box-shadow:0 5px 15px rgba(0,0,0,0.2);

}


h2{

    text-align:center;
    margin-bottom:25px;
    color:#1e293b;

}



.input-group{

    margin-bottom:18px;

}



label{

    display:block;
    font-weight:bold;
    margin-bottom:8px;
    color:#333;

}



input{

    width:100%;
    padding:12px;
    border:1px solid #ccc;
    border-radius:6px;
    font-size:15px;

}



input:focus{

    outline:none;
    border-color:#2563eb;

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

    text-align:center;
    margin-top:15px;

}


.back a{

    text-decoration:none;
    color:#2563eb;

}


</style>


</head>


<body>


<div class="container">


<h2>Add New Book</h2>



<form action="AddBook" method="post">


<div class="input-group">

<label>Book Name</label>

<input type="text"
name="bookName"
required>

</div>



<div class="input-group">

<label>Author ID</label>

<input type="number"
name="authorId"
required>

</div>



<div class="input-group">

<label>Category ID</label>

<input type="number"
name="categoryId"
required>

</div>



<div class="input-group">

<label>Publisher ID</label>

<input type="number"
name="publishId"
required>

</div>



<div class="input-group">

<label>Publish Year</label>

<input type="number"
name="publishYear"
required>

</div>



<div class="input-group">

<label>Language</label>

<input type="text"
name="language"
required>

</div>



<div class="input-group">

<label>Price</label>

<input type="number"
name="price"
required>

</div>



<button type="submit">
Add Book
</button>


</form>



<div class="back">

<a href="ViewBook">
Back to Books
</a>

</div>


</div>


</body>

</html>