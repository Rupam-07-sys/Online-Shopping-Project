<%@page import="project.ConnectionProvider"%>
<%@page import="java.sql.*"%>
<%@include file="adminHeader.jsp"%>
<%@include file="../footer.jsp"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Cancelled Orders</title>
<link rel="stylesheet" href="../css/ordersReceived-style.css">

<style>
.th-style{
    width:25%;
}
</style>

</head>
<body>

<div style="color:white;text-align:center;font-size:30px;">
    Cancelled Orders <i class="fas fa-window-close"></i>
</div>

<%
String msg = request.getParameter("msg");

if("cancel".equals(msg)){
%>
<h3 class="alert">Order Cancelled Successfully!</h3>
<%
}
else if("updated".equals(msg)){
%>
<h3 class="alert">Successfully Updated!</h3>
<%
}
else if("wrong".equals(msg)){
%>
<h3 class="alert">Something went wrong! Try Again!</h3>
<%
}
%>

<table id="customers">

<tr>
    <th>Mobile Number</th>
    <th>Product Name</th>
    <th>Quantity</th>
    <th><i class="fa fa-inr"></i> Sub Total</th>
    <th>Address</th>
    <th>City</th>
    <th>State</th>
    <th>Country</th>
    <th>Order Date</th>
    <th>Expected Delivery</th>
    <th>Payment Method</th>
    <th>T-ID</th>
    <th>Status</th>
</tr>

<%
try{

    Connection con = ConnectionProvider.getCon();
    Statement st = con.createStatement();

    ResultSet rs = st.executeQuery(
    		"SELECT * FROM cart INNER JOIN product " +
    		"ON cart.product_id = product.id " +
    		"WHERE cart.status='Cancel'"
    		);
    while(rs.next()){
%>

<tr>

    <td><%=rs.getString(10)%></td>

    <td><%=rs.getString(17)%></td>

    <td><%=rs.getString(3)%></td>

    <td>
        <i class="fa fa-inr"></i>
        <%=rs.getString(5)%>
    </td>

    <td><%=rs.getString(6)%></td>

    <td><%=rs.getString(7)%></td>

    <td><%=rs.getString(8)%></td>

    <td><%=rs.getString(9)%></td>

    <td><%=rs.getString(11)%></td>

    <td><%=rs.getString(12)%></td>

    <td><%=rs.getString(13)%></td>

    <td><%=rs.getString(14)%></td>

    <td><%=rs.getString(15)%></td>

</tr>

<%
    }

    rs.close();
    st.close();
    con.close();

}catch(Exception e){
    out.println(e);
}
%>

</table>

<br><br><br>

</body>
</html>