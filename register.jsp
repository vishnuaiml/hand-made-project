<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%@ page import="java.sql.*" %>
<%
if(request.getParameter("register")!=null){
    String name=request.getParameter("uname");
    String pass=request.getParameter("upass");
    try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hellomobile","root","");
        PreparedStatement ps=con.prepareStatement("INSERT INTO upassword(uname,upass) VALUES(?,?)");
        ps.setString(1,name);
        ps.setString(2,pass);
        int i=ps.executeUpdate();
        if(i>0){
            out.println("<h3>Registration Successful!</h3>");
            out.println("<a href='ulogin.jsp'>Login Here</a>");
        }
        con.close();
    }
    catch(Exception e) {
        out.println("Error: "+e.getMessage());
    }
}
%>
<html>
<head>
<title>USER REGISTRATION</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>
<body>
<header class="site-header">
  <a class="brand" href="home.jsp">
    <img src="${pageContext.request.contextPath}/hellologo.jpg" alt="Hello Mobile logo">
    <span class="brand-copy"><strong>HELLO MOBILE</strong><span>Mobiles &amp; Laptops</span></span>
  </a>
  <a class="header-link" href="home.jsp">Home</a>
</header>

<center>
<h2>NEW USER REGISTRATION</h2>
<form method="post"><table>
<tr><th>USERNAME:<input type="text" name="uname" required></th></tr>
<tr><th>PASSWORD:<input type="password" name="upass" required></th></tr>
<tr><th><button type="submit" name="register" value="yes">Register</button></th></tr>
</table>
</form>
<br>
<a href="ulogin.jsp">Already have an account? Login</a>
</center>
</body>
</html>