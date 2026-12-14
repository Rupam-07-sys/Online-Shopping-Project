<%@page import = "project.ConnectionProvider" %>
<%@page import = "java.sql.*" %>
<%@include file = "changeDetailsHeader.jsp" %>
<%@include file = "footer.jsp" %>

<html>
<head>
<link rel="stylesheet" href="css/changeDetails.css">
<script src='https://kit.fontawesome.com/a076d05399.js'></script>
<title>Change Security Question</title>
</head>
<body>
<%
	String msg=request.getParameter("msg");
	if("done".equals(msg))
	{
%>

<h3 id= "successMsg" class="alert">Your security Question successfully changed !</h3>
<%} %>
<%
	if("invalid".equals(msg))
	{
%>
<h3 id= "successMsg"  class="alert">Your Password is wrong!</h3>
<%} %>

<form action="changeSecurityQuestionAction.jsp" method="post">

<h3>Select Your New Securtiy Question</h3>
  <select class="input-style" name="securityQuestion">
  	<option value="">---Select Option---</option>
	<option value="what is your first car?">What is your first car ?</option>
	<option value="what is the name of your first pet?">What is the name of your first pet ?</option>
  	<option value="what is your home town?">What is your home town?</option>		
  </select>
 <hr>
 <h3>Enter Your New Answer</h3>
 <input class="input-style" type="text" name="newAnswer" placeholder="Enter Your New Answer" required>
 
<hr>
<h3>Enter Password (For Security)</h3>
<input class="input-style" type="password" name="password" placeholder="Enter Your New Password(for security)" required>
<hr>
<button class="button" type="submit">Save <i class='far fa-arrow-alt-circle-right'></i>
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