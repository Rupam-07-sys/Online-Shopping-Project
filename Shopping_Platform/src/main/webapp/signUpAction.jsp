<%@page import = "project.ConnectionProvider" %>
<%@page import = "java.sql.*" %>
<%
	String Name = request.getParameter("name");
	String Email = request.getParameter("email");
	String MobileNumber = request.getParameter("mobileNumber");
	String SecurityQuestion = request.getParameter("securityQuestion");
	String Answer = request.getParameter("answer");
	String Password = request.getParameter("password");
	String Address = "";
	String City = "";
	String State = "";
	String Country = "";
	
	try{
		Connection con = ConnectionProvider.getCon();
		PreparedStatement ps = con.prepareStatement("insert into users values(?,?,?,?,?,?,?,?,?,?)");
		ps.setString(1, Name);
		ps.setString(2, Email);
		ps.setString(3, MobileNumber);
		ps.setString(4,SecurityQuestion);
		ps.setString(5,Answer);
		ps.setString(6,Password);
		ps.setString(7,Address);
		ps.setString(8,City);
		ps.setString(9,State);
		ps.setString(10,Country);
		ps.executeUpdate();
		response.sendRedirect("signup.jsp?msg=valid");
		
	}catch(Exception e){
		System.out.print(e);
		response.sendRedirect("signup.jsp?msg=Invalid");

	}


%>