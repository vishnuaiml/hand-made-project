<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<title>Show All Products</title>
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

<h2>ALL PRODUCTS</h2>
<table width=50%, border="1">
<tr>
<th>Category</th>
<th>Product ID</th>
<th>Brand</th>
<th>Model</th>
<th>Price</th>
<th>Quantity</th>
</tr>
<%
try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    String url="jdbc:mysql://localhost:3306/hellomobile";
    String username="root";
    String password="";
    try(Connection con=DriverManager.getConnection(url,username,password);
        Statement st=con.createStatement();
        ResultSet rs=st.executeQuery("SELECT * FROM hello")){
        boolean found=false;

        while(rs.next()){
            found=true;
%>
<tr>
<td><%=rs.getString("category")%></td>
<td><%=rs.getString("id")%></td>
<td><%=rs.getString("brand")%></td>
<td><%=rs.getString("model")%></td>
<td><%=rs.getDouble("price")%></td>
<td><%=rs.getInt("qty")%></td>
</tr>
<%
        }
        if(!found){
            out.println("<tr><td colspan='6'>No Products Found!</td></tr>");
        }
    }
}catch(Exception e){
    out.println("<h3>Error: "+e.getMessage()+"</h3>");
}
%>
</table>
<br>
<a href="admin.jsp">BACK TO ADMIN HOME</a>
</body>
</html>