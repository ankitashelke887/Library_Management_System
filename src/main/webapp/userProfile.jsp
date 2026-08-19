<%@page import="com.library.dto.Users"%>

<%
Users user = (Users) session.getAttribute("user");

if(user == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Profile</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Segoe UI,sans-serif;
}

body{
background:#eef2f7;
}

.header{
background:#1f3b73;
color:white;
padding:18px 40px;
display:flex;
justify-content:space-between;
align-items:center;
}

.header h2{
font-size:28px;
}

.container{
display:flex;
justify-content:center;
padding:40px;
}

.card{
width:650px;
background:white;
border-radius:15px;
box-shadow:0 10px 20px rgba(0,0,0,.15);
overflow:hidden;
}

.top{
background:#1f3b73;
padding:30px;
text-align:center;
color:white;
}

.avatar{
width:100px;
height:100px;
background:white;
color:#1f3b73;
border-radius:50%;
display:flex;
justify-content:center;
align-items:center;
font-size:40px;
font-weight:bold;
margin:auto;
margin-bottom:15px;
}

.form{
padding:30px;
}

.row{
margin-bottom:18px;
}

label{
display:block;
margin-bottom:8px;
font-weight:bold;
color:#1f3b73;
}

input,textarea{
width:100%;
padding:12px;
border:1px solid #ccc;
border-radius:6px;
font-size:15px;
}

input[readonly]{
background:#f4f4f4;
}

.buttons{
display:flex;
justify-content:space-between;
margin-top:30px;
}

.update{
background:#28a745;
color:white;
border:none;
padding:12px 25px;
border-radius:6px;
cursor:pointer;
font-size:16px;
}

.update:hover{
background:#218838;
}

.back{
text-decoration:none;
background:#1f3b73;
color:white;
padding:12px 25px;
border-radius:6px;
}

.back:hover{
background:#16305d;
}

.success{
background:#d4edda;
color:#155724;
padding:12px;
margin-bottom:20px;
border-radius:5px;
}

.error{
background:#f8d7da;
color:#721c24;
padding:12px;
margin-bottom:20px;
border-radius:5px;
}
.password-box{
    display:flex;
    align-items:center;
    gap:10px;
}

.password-box input{
    flex:1;
}

.show-btn{
    background:#2563eb;      /* Blue */
    color:white;
    border:none;
    padding:8px 14px;        /* Smaller size */
    border-radius:5px;
    cursor:pointer;
    font-size:13px;
    font-weight:bold;
    min-width:65px;
    transition:0.3s;
}

.show-btn:hover{
    background:#1d4ed8;      /* Darker blue */
}

</style>

</head>

<body>

<div class="header">

<h2>Library Management System</h2>

<h3>Welcome, <%=user.getuName()%></h3>

</div>

<div class="container">

<div class="card">

<div class="top">

<div class="avatar">

<%=user.getuName().substring(0,1).toUpperCase()%>

</div>

<h2>User Profile</h2>

</div>

<div class="form">

<%
if(request.getAttribute("success")!=null){
%>

<div class="success">
<%=request.getAttribute("success")%>
</div>

<%
}
%>

<%
if(request.getAttribute("error")!=null){
%>

<div class="error">
<%=request.getAttribute("error")%>
</div>

<%
}
%>

<form action="update" method="post">

<div class="row">
<label>User ID</label>
<input type="text" name="userId"
value="<%=user.getUserId()%>" readonly>
</div>

<div class="row">
<label>Full Name</label>
<input type="text"
name="uName"
value="<%=user.getuName()%>" required>
</div>

<div class="row">
<label>Email</label>
<input type="email"
name="email"
value="<%=user.getEmail()%>" required>
</div>

<div class="row">
<label>Phone Number</label>
<input type="text"
name="uPhone"
value="<%=user.getuPhone()%>" required>
</div>

<div class="row">
<label>Address</label>
<textarea
name="address"
rows="3"><%=user.getAddress()%></textarea>
</div>

<div class="row">

    <label>Password</label>

    <div class="password-box">

        <input type="password"
               id="password"
               name="password"
               value="<%=user.getPassword()%>"
               required>

        <button type="button"
                class="show-btn"
                id="showBtn"
                onclick="togglePassword()">
            Show
        </button>

    </div>

</div>



<div class="buttons">

<button class="update">
Update Profile
</button>

<a href="userdashboard.jsp" class="back">
Back
</a>

</div>

</form>

</div>

</div>

</div>
<script>

function togglePassword(){

    var password = document.getElementById("password");
    var button = document.getElementById("showBtn");

    if(password.type === "password"){
        password.type = "text";
        button.innerHTML = "Hide";
    }
    else{
        password.type = "password";
        button.innerHTML = "Show";
    }
}

</script>
</body>
</html>