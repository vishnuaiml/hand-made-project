
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
if(session.getAttribute("user")==null){
    response.sendRedirect("home.jsp");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
<title>User Home</title>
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

<h2>USER HOME</h2>
<h3>WELCOME <%=session.getAttribute("user")%></h3>
<a href="mobile.jsp">MOBILE</a><br><br>
<a href="laptop.jsp">LAPTOP</a><br><br>
<a href="viewproducts.jsp">VIEW PRODUCTS</a><br><br>
<a href="cart.jsp">MY CART</a><br><br>
<a href="myorders.jsp">MY ORDERS</a><br><br>
<a href="logout.jsp">LOGOUT</a>
</body>
</html>