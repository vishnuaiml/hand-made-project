
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<title>Search Product</title>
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

<h2>SEARCH PRODUCT</h2>
<form method="POST">
Product ID:
<input type="text" name="id" required>
<button type="submit">SEARCH</button>
</form>
<br>
<%
if("POST".equalsIgnoreCase(request.getMethod())){
    String id=request.getParameter("id");
    try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url="jdbc:mysql://localhost:3306/hellomobile";
        String username="root";
        String password="";
        try(Connection con=DriverManager.getConnection(url,username,password);
            PreparedStatement ps=con.prepareStatement("SELECT * FROM hello WHERE id=?")){
            ps.setString(1,id);
            try(ResultSet rs=ps.executeQuery()){
                if(rs.next()){
%>
<table width=50%, border="1">
<tr><th>Category</th><td><%=rs.getString("category")%></td></tr>
<tr><th>Product ID</th><td><%=rs.getString("id")%></td></tr>
<tr><th>Brand</th><td><%=rs.getString("brand")%></td></tr>
<tr><th>Model</th><td><%=rs.getString("model")%></td></tr>
<tr><th>Price</th><td><%=rs.getDouble("price")%></td></tr>
<tr><th>Quantity</th><td><%=rs.getInt("qty")%></td></tr>
</table>
<%
                }else{
                    out.println("<h3>Product Not Found!</h3>");
                }
            }
        }

    }catch(Exception e){
        out.println("<h3>Error: "+e.getMessage()+"</h3>");
    }
}
%>
<br>
<a href="admin.jsp">BACK TO ADMIN HOME</a>
</body>
</html>