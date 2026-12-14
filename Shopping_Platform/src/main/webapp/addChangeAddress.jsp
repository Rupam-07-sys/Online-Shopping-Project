<%@page import = "project.ConnectionProvider" %>
<%@page import = "java.sql.*" %>
<%@include file = "changeDetailsHeader.jsp" %>
<%@include file = "footer.jsp" %>
<html>
<head>
<link rel="stylesheet" href="css/changeDetails.css">
<script src='https://kit.fontawesome.com/a076d05399.js'></script>
<title>Add or Change Password</title>
</head>
<body>
<%
	String msg = request.getParameter("msg");
	if("valid".equals(msg))
		{
%>
<h3 class="alert">Address Successfully Updated !</h3>
<%} %>
<%
	if("invalid".equals(msg))
	{
%>

<h3 class="alert">Some thing Went Wrong! Try Again!</h3>
<%} %>

<%
try{
	Connection con = ConnectionProvider.getCon();
	Statement st = con.createStatement();
	ResultSet rs = st.executeQuery("select * from users where email='"+email+"'");
while(rs.next())
{

%>

<form action="addChangeAddressAction.jsp" method="post">
<h3>Enter Address</h3>
<input class="input-style" type="text" name="address" placeholder="Enter The Address" required>
 
 <hr>
 <h3>Enter city</h3>
 <input class="input-style" type="text" name="city" placeholder="Enter The City" required>
 
 
<hr>
<h3>Enter State</h3>
<%
	String state = rs.getString("state");
%>
<select class="input-style" name="state" required>
	<option value="">---select state---</option>
	<option value="Delhi" <%=state.equals("Delhi")? "selected" : " " %>>Delhi</option>
		<option value="Delhi" <%=state.equals("Mumbai")? "selected" : " " %>>Mumbai</option>
		<option value="Delhi" <%=state.equals("West Bengal")? "selected" : " " %>>West Bengal</option>
		<option value="Delhi" <%=state.equals("Punjab")? "selected" : " " %>>Punjab</option>
		<option value="Delhi" <%=state.equals("Hydrabad")? "selected" : " " %>>Hydrabad</option>
		<option value="Delhi" <%=state.equals("Pune")? "selected" : " " %>>Pune</option>
		<option value="Delhi" <%=state.equals("Chennai")? "selected" : " " %>>Chennai</option>
		<option value="Delhi" <%=state.equals("Uttarpradesh")? "selected" : " " %>>Uttarpradesh</option>
		<option value="Delhi" <%=state.equals("Bengalore")? "selected" : " " %>>Bengalore</option>
	
</select>


<hr>
<h3>Enter country</h3>
<%
	String country = rs.getString("country");
%>
<select class="input-style" name="country" required>
	<option value="">---select country---</option>
	<option value="India" <%=country.equals("india")?"selected" : " " %>>India</option>
</select>

<hr>
<button class="button" type="submit" >
	save<i class="far fa-arrow-alt-circle-right"></i>
 </button>
</form>
<% 
} 
}catch(Exception e)
{
	System.out.print(e);
}%>

</body>
<br><br><br>
</html>