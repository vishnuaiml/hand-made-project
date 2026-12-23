<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>HOME</title>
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

<center><table><tr><th><a href="alogin.jsp">ADMINISTRATOR LOGIN</a></th></tr><tr><th><a href="ulogin.jsp">USER LOGIN</a></th></tr><tr><th><a href="register.jsp">NEW USER REGISTER</a></th></tr></table></center>
</body>
</html>