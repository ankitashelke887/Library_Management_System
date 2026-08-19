<%
int publisherId = Integer.parseInt(request.getParameter("publisherId"));
String pName = request.getParameter("pName");
String pEmail = request.getParameter("pEmail");
String pPhone = request.getParameter("pPhone");
String pAddress = request.getParameter("pAddress");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Publisher</title>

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
    justify-content:center;
    align-items:center;
    height:100vh;
}

.container{
    width:450px;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 4px 10px rgba(0,0,0,.2);
}

h2{
    text-align:center;
    margin-bottom:20px;
    color:#1e293b;
}

label{
    font-weight:bold;
}

input,textarea{
    width:100%;
    padding:10px;
    margin:8px 0 15px;
    border:1px solid #ccc;
    border-radius:5px;
    font-size:15px;
}

textarea{
    resize:none;
}

button{
    width:100%;
    padding:12px;
    background:#2563eb;
    color:white;
    border:none;
    border-radius:5px;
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

<h2>Update Publisher</h2>

<form action="UpdatePublisher" method="post">

<input type="hidden" name="publisherId" value="<%=publisherId%>">

<label>Publisher Name</label>
<input
type="text"
name="pName"
value="<%=pName%>"
required>

<label>Email</label>
<input
type="email"
name="pEmail"
value="<%=pEmail%>"
required>

<label>Phone</label>
<input
type="text"
name="pPhone"
value="<%=pPhone%>"
required>

<label>Address</label>
<textarea
name="pAddress"
rows="4"
required><%=pAddress%></textarea>

<button type="submit">
Update Publisher
</button>

</form>

</div>

</body>
</html>