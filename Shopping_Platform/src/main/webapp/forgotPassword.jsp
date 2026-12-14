<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="css/signup-style.css">
<title>ForgotPassword</title>
</head>
<body>
<div id='container'>
  <div class='signup'>
  <form action="forgotPasswordAction.jsp" method="post">
  	<input type="email" name="email" placeholder="Enter The Email" required>
  	<input type="number" name="mobileNumber" placeholder="Enter The Mobile Number" required>
  	
  	<select name="securityQuestion">
  	<option value="What is Your First Car?">What is Your First Car?</option>
  	<option value="What is Your First Pet?">What is Your First Pet?</option>
  	</select>
  
  	<input type="text" name="answer" placeholder="Enter Answer" required>
  	<input type="password" name="newPassword" placeholder="Enter The New Password" required>
  	<input type="submit" value="Change Password">
  </form>
     
      <h2><a href="login.jsp">Login</a></h2>
  </div>
  <div class='whyforgotPassword'>
   
   <%
   String msg = request.getParameter("msg");
   if("done".equals(msg))
   {
	   %>
	   <h1>Password Changed Successfully!</h1>
   
<%} %>   

<%
	if("Invalid".equals(msg))
	{
%>
<h1>Some thing Went Wrong! Try Again !</h1>
<%} %>

    <h2>Online Shopping</h2>
    <p>The Online Shopping System is the application that allows the users to shop online without going to the shops to buy them.</p>
  </div>
</div>
<script>
    if (window.location.search.includes("msg=")) {
        window.history.replaceState(
            {},
            document.title,
            window.location.pathname
        );
    }
</script>
</body>
</html>