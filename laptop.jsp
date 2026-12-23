<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
if(session.getAttribute("user")==null){
    response.sendRedirect("ulogin.jsp");
    return;
}
%>
<!DOCTYPE html>
<html>
<head><title>Laptop Products</title><link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>
<body>
<header class="site-header">
  <a class="brand" href="home.jsp">
    <img src="${pageContext.request.contextPath}/hellologo.jpg" alt="Hello Mobile logo">
    <span class="brand-copy"><strong>HELLO MOBILE</strong><span>Mobiles &amp; Laptops</span></span>
  </a>
  <a class="header-link" href="home.jsp">Home</a>
</header>

<h2>LAPTOP PRODUCTS</h2>
<table border="1">
<tr>
<th>Product ID</th><th>Brand</th><th>Model</th>
<th>Price</th><th>Quantity</th><th>Action</th>
</tr>
<%
try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    try(Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hellomobile","root","");
        PreparedStatement ps=con.prepareStatement("SELECT * FROM hello WHERE category=? AND qty>0")){
        ps.setString(1,"Laptop");
        try(ResultSet rs=ps.executeQuery()){
            boolean found=false;
            while(rs.next()){
                found=true;
%>
<tr>
<td><%=rs.getString("id")%></td>
<td><%=rs.getString("brand")%></td>
<td><%=rs.getString("model")%></td>
<td><%=rs.getDouble("price")%></td>
<td><%=rs.getInt("qty")%></td>
<td>
<form action="addtocart.jsp" method="post">
<input type="hidden" name="product_id" value="<%=rs.getString("id")%>">
<input type="number" name="qty" min="1" max="<%=rs.getInt("qty")%>" value="1" required>
<button type="submit">ADD TO CART</button>
</form>
</td>
</tr>
<%
            }
            if(!found) out.println("<tr><td colspan='6'>No Laptop Products Available!</td></tr>");
        }
    }
}catch(Exception e){
    out.println("<h3>Error: "+e.getMessage()+"</h3>");
}
%>
</table>
<br>
<a href="userhome.jsp">BACK TO USER HOME</a>
</body>
</html>