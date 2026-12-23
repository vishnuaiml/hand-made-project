<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>ADMIN CONSOLE</title>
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

<h1>WELCOME TO ADMIN CONSOLE</h1>
<table width=100%>
<tr>
<th><a href="ainsert.jsp">ADD DATA</a></th>
<th><a href="aupdate.jsp">UPDATE DATA</a></th>
<th><a href="adisplay.jsp">SHOW ALL DATA</a></th>
<th><a href="asearch.jsp">SEARCH DATA</a></th>
<th><a href="adelete.jsp">DELETE DATA</a></th>
<th><a href="vieworder.jsp">VIEW ORDER</a></th>
<th><a href="logout.jsp">LOGOUT!!</a></th>
</table>
</body>
</html>