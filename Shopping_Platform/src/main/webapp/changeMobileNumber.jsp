<%@page import = "project.ConnectionProvider" %>
<%@page import = "java.sql.*" %>
<%@include file = "changeDetailsHeader.jsp" %>
<%@include file = "footer.jsp" %>
<html>
<head>
<link rel="stylesheet" href="css/changeDetails.css">

<title>Message Us</title>
</head>
<body>
<%
	String msg=request.getParameter("msg");
	if("done".equals(msg)){
%>
<h3 id="successMsg" class="alert">Your Mobile Number successfully changed!</h3>
<%} %>
<%
	if("wrong".equals(msg)){
%>
<h3 id="successMsg" class="alert">Your Password is wrong!</h3>
<%} %>

<form action="changeMobileNumberAction.jsp" method="post" >
 <h3>Enter Your New Mobile Number</h3>
 <input class="input-style" type="number" name="mobileNumber" placeholder="Enter New Mobile Number" required>
 
 <hr>
<h3>Enter Password (For Security)</h3>
<input class="input-style" type="password" name="userPassword" placeholder="Enter Password(for Security)" required>
<hr>
<button class="button" type="submit">
Save <i class='far fa-arrow-alt-circle-right'></i>
 </button>
</form>
</body>
<br><br><br>
<script type="text/javascript">
setTimeout(function () {
    const msg = document.getElementById("successMsg");
    if (msg) {
        msg.style.display = "none";
    }
}, 5000); // Hide after 5 seconds
</script>
</html>