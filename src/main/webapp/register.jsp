<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>User Registration | Library Management System</title>


<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, Helvetica, sans-serif;
}


body{

    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:#f4f6f9;

}



.container{

    width:450px;
    background:white;
    padding:35px;
    border-radius:15px;
    box-shadow:0 5px 20px rgba(0,0,0,0.2);

}



.container h2{

    text-align:center;
    color:#1e3a8a;
    margin-bottom:25px;

}



.input-group{

    margin-bottom:18px;

}



.input-group label{

    display:block;
    margin-bottom:6px;
    font-weight:bold;
    color:#333;

}



.input-group input,
.input-group textarea{

    width:100%;
    padding:12px;
    border:1px solid #ccc;
    border-radius:8px;
    font-size:15px;

}



.input-group textarea{

    height:80px;
    resize:none;

}



.btn{

    width:100%;
    padding:13px;
    background:#2563eb;
    color:white;
    border:none;
    border-radius:8px;
    font-size:16px;
    cursor:pointer;
    font-weight:bold;

}



.btn:hover{

    background:#1d4ed8;

}



.login-link{

    text-align:center;
    margin-top:20px;

}



.login-link a{

    text-decoration:none;
    color:#2563eb;
    font-weight:bold;

}



.error{

    color:red;
    text-align:center;
    margin-bottom:15px;

}



.success{

    color:green;
    text-align:center;
    margin-bottom:15px;

}

</style>


</head>


<body>


<div class="container">


<h2>
📚 User Registration
</h2>



<%

String error=(String)request.getAttribute("error");

String success=(String)request.getAttribute("success");


if(error!=null){

%>

<p class="error">
<%=error%>
</p>


<%

}


if(success!=null){

%>

<p class="success">
<%=success%>
</p>


<%

}

%>




<form action="register" method="post">


<div class="input-group">

<label>
Full Name
</label>

<input type="text" 
       name="name"
       placeholder="Enter your name"
       required>

</div>




<div class="input-group">

<label>
Email
</label>

<input type="email"
       name="email"
       placeholder="Enter your email"
       required>

</div>




<div class="input-group">

<label>
Phone Number
</label>

<input type="tel"
       name="phone"
       placeholder="Enter phone number"
       required>

</div>




<div class="input-group">

<label>
Address
</label>

<textarea name="address"
          placeholder="Enter address"
          required></textarea>

</div>




<div class="input-group">

<label>
Password
</label>

<input type="password"
       name="password"
       placeholder="Create password"
       required>

</div>




<div class="input-group">

<label>
Confirm Password
</label>

<input type="password"
       name="confirm"
       placeholder="Confirm password"
       required>

</div>




<button class="btn" type="submit">

Register

</button>



</form>




<div class="login-link">

Already have an account?

<a href="login.jsp">
Login
</a>

</div>



</div>


</body>

</html>