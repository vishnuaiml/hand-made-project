<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>

<%@ page import="java.sql.*" %>

<%
if(request.getParameter("login") != null) {

    String name = request.getParameter("uname");
    String pass = request.getParameter("upass");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/hellomobile",
            "root", "");

        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM upassword WHERE uname=? AND upass=?");

        ps.setString(1, name);
        ps.setString(2, pass);

        ResultSet rs = ps.executeQuery();

        if(rs.next()) {
            session.setAttribute("user", name);
            response.sendRedirect("userhome.jsp");
        }
        else {
            out.println("<h3>Invalid Username or Password</h3>");
        }

        con.close();
    }
    catch(Exception e) {
        out.println(e);
    }
}
%>

<html>
<head>
<title>USER LOGIN</title>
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
<h2>USER LOGIN</h2><table>
<form method="post">
<h4><tr><th>USERNAME:<input type="text" name="uname" required></th></tr></h4><br>
<h4><tr><th>PASSWORD:<input type="password" name="upass" required></th></tr></h4><br><br>
<h4><tr><th><button type="submit" name="login" value="yes">Login</button></th></tr></h4><br>
<tr><th><a href="home.jsp">BACK TO HOME</a></th></tr>
</table>
</form>
</center>
</body>
</html>
