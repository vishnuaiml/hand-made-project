<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
if(session.getAttribute("user")==null){
    response.sendRedirect("ulogin.jsp");
    return;
}
String uname=(String)session.getAttribute("user");
%>
<!DOCTYPE html>
<html>
<head>
<title>My Orders</title>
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

<h2>MY ORDERS</h2>
<table border="1">
<tr>
<th>Order ID</th>
<th>Order Date</th>
<th>Product ID</th>
<th>Brand</th>
<th>Model</th>
<th>Price</th>
<th>Quantity</th>
<th>Total</th>
</tr>
<%
try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    try(Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hellomobile","root","");
        PreparedStatement ps=con.prepareStatement(
        "SELECT o.order_id,o.order_date,o.total_amount,i.product_id,i.brand,i.model,i.price,i.qty FROM orders o JOIN order_items i ON o.order_id=i.order_id WHERE o.uname=? ORDER BY o.order_id DESC")){
        ps.setString(1,uname);
        try(ResultSet rs=ps.executeQuery()){
            boolean found=false;
            while(rs.next()){
                found=true;
%>
<tr>
<td><%=rs.getInt("order_id")%></td>
<td><%=rs.getTimestamp("order_date")%></td>
<td><%=rs.getString("product_id")%></td>
<td><%=rs.getString("brand")%></td>
<td><%=rs.getString("model")%></td>
<td><%=rs.getDouble("price")%></td>
<td><%=rs.getInt("qty")%></td>
<td><%=rs.getDouble("total_amount")%></td>
</tr>
<%
            }
            if(!found){
                out.println("<tr><td colspan='8'>No Orders Found!</td></tr>");
            }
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