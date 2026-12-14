<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="css/signup-style.css">
<title>Signup</title>
</head>
<body>
<div id='container'>
  <div class='signup'>
  
  <form action="signUpAction.jsp" method="post">
  <input type="text" name="name" placeholder="Enter name" required>
  <input type="email" name="email" placeholder="Enter Email" required>
  <input type="number" name="mobileNumber" placeholder="Enter number" required>
  
  <select name="securityQuestion" required>
  	<option value="What is Your First Car?">What is Your First Car?</option>
  	<option value="What is your First Pet?">What is your First Pet?</option>
  </select>
  <input type="text" name="answer" placeholder="answer" required>
  <input type="password" name="password" placeholder="Enter Password" required>
  <input type="submit" value="signup">
  
  </form>
  
  
    
      <h2><a href="login.jsp">Login</a></h2>
  </div>
  <div class='whysign'>

<%
    String msg = request.getParameter("msg");

    if("valid".equals(msg)) {
%>
    <h1>Successfully Updated</h1>
<%
    } else if("Invalid".equals(msg)) {
%>
    <h1>Something Went Wrong! Try Again!</h1>
<%
    }
%>





    <h2>Online Shopping</h2>
    <p>The Online Shopping System is the application that allows the users to shop online without going to the shops to buy them.</p>
  </div>
</div>

</body>
</html>