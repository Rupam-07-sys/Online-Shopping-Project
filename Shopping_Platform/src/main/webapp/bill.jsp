<%@page import = "project.ConnectionProvider" %>
<%@page import = "java.sql.*" %>	
<%@include file="footer.jsp" %>
<html>
<head>
<link rel="stylesheet" href="css/bill.css">
<title>Bill</title>
</head>
<body>
<%
String email = session.getAttribute("email").toString();
try{
	int total = 0;
	int sno = 0;
	Connection con = ConnectionProvider.getCon();
	Statement st = con.createStatement();
	ResultSet rs = st.executeQuery("select sum(total) from cart where email='"+email+"' and status='bill'");
	while(rs.next())
	{
		total = rs.getInt(1);
	}
	ResultSet rs1 = st.executeQuery(
			"select * from users inner join cart on users.email=cart.email where cart.email='"+email+"' and cart.status='bill'");	while(rs1.next())
	{

%>
<h3>Online shopping Bill (BTech Days)</h3>
<hr>
<div class="invoice-container">

    <div class="invoice-row">
        <div>Name: <%=rs1.getString(1)%></div>
        <div>Email: <%=email%></div>
        <div>Mobile: <%=rs1.getString(20)%></div>
    </div>

    <div class="invoice-row">
        <div>Order Date: <%=rs1.getString(21)%></div>
        <div>Payment Method: <%=rs1.getString(23)%></div>
        <div>Expected Delivery: <%=rs1.getString(22)%></div>
    </div>

    <div class="invoice-row">
        <div>Transaction Id: <%=rs1.getString(24)%></div>
        <div>City: <%=rs1.getString(17)%></div>
        <div>Address: <%=rs1.getString(16)%></div>
    </div>

    <div class="invoice-row">
        <div>State: <%=rs1.getString(18)%></div>
        <div>Country: <%=rs1.getString(19)%></div>
        <div></div>
    </div>

</div>
<hr>


	
	<br>
	
<table id="customers">
<h3>Product Details</h3>
  <tr>
  	<th>S.No</th>
    <th>Product Name</th>
    <th>category</th>
    <th>Price</th>
    <th>Quantity</th>
     <th>Sub Total</th>
  </tr>
  <%
  ResultSet rs2 = st.executeQuery("select * from cart inner join product on cart.product_id=product.id where cart.email='"+email+"' and cart.status='bill'");
  while(rs2.next())
  {
	  sno += 1;
  
  %>
    
  
  <tr>
	<td><%=sno %></td>
    <td><%=rs2.getString(17) %></td>
    <td><%=rs2.getString(18) %></td>
    <td><%=rs2.getString(19) %></td>
    <td><%=rs2.getString(3) %></td>
     <td><%=rs2.getString(5) %></td>
  
  <tr>
<%} %>
</table>
<div class="total-box">
    Total:<%=total%>
</div>
<div >
<a href="continueShopping.jsp">
	<button class="button left-button no-print">Continue Shopping</button>
</a>
<a onclick="window.print();">
        <button class="button right-button no-print">Print</button>
    </a>
</div>
<br><br><br><br>
<%
	}
			
}
catch(Exception e)
{
	System.out.println(e);
}%>




</body>
</html>