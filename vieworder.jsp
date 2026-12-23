<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
if(session.getAttribute("admin")==null){
    response.sendRedirect("alogin.jsp");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
<title>View Orders</title>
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

<h2>ALL CUSTOMER ORDERS</h2>
<table width=70% border="1">
<tr>
<th>Order ID</th>
<th>Username</th>
<th>Order Date</th>
<th>Product ID</th>
<th>Brand</th>
<th>Model</th>
<th>Price</th>
<th>Quantity</th>
<th>Order Total</th>
</tr>
<%
try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    String url="jdbc:mysql://localhost:3306/hellomobile";
    String username="root";
    String password="";
    try(Connection con=DriverManager.getConnection(url,username,password);
        Statement st=con.createStatement();
        ResultSet rs=st.executeQuery(
        "SELECT o.order_id,o.uname,o.order_date,o.total_amount,"+
        "i.product_id,i.brand,i.model,i.price,i.qty "+
        "FROM orders o JOIN order_items i ON o.order_id=i.order_id "+
        "ORDER BY o.order_id DESC")){
        boolean found=false;
        while(rs.next()){
            found=true;
%>
<tr>
<td><%=rs.getInt("order_id")%></td>
<td><%=rs.getString("uname")%></td>
<td><%=rs.getTimestamp("order_date")%></td>
<td><%=rs.getString("product_id")%></td>
<td><%=rs.getString("brand")%></td>
<td><%=rs.getString("model")%></td>
<td>Rs. <%=rs.getDouble("price")%></td>
<td><%=rs.getInt("qty")%></td>
<td>Rs. <%=rs.getDouble("total_amount")%></td>
</tr>
<%
        }
        if(!found){
            out.println("<tr><td colspan='9'>No Orders Found!</td></tr>");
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