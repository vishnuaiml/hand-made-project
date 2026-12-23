<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
if(session.getAttribute("user")==null){
    response.sendRedirect("ulogin.jsp");
    return;
}
String uname=(String)session.getAttribute("user");
if("POST".equalsIgnoreCase(request.getMethod())){
    String deleteid=request.getParameter("deleteid");
    if(deleteid!=null){
        try{
            Class.forName("com.mysql.cj.jdbc.Driver");
            try(Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hellomobile","root","");
                PreparedStatement ps=con.prepareStatement("DELETE FROM cart WHERE uname=? AND product_id=?")){
                ps.setString(1,uname);
                ps.setString(2,deleteid);
                ps.executeUpdate();
            }
        }catch(Exception e){
            out.println("<h3>Error: "+e.getMessage()+"</h3>");
        }
    }
    response.sendRedirect("cart.jsp");
    return;
}
%>
<!DOCTYPE html>
<html>
<head><title>My Cart</title><link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>
<body>
<header class="site-header">
  <a class="brand" href="home.jsp">
    <img src="${pageContext.request.contextPath}/hellologo.jpg" alt="Hello Mobile logo">
    <span class="brand-copy"><strong>HELLO MOBILE</strong><span>Mobiles &amp; Laptops</span></span>
  </a>
  <a class="header-link" href="home.jsp">Home</a>
</header>

<h2>MY CART</h2>
<table border="1">
<tr>
<th>Product ID</th>
<th>Brand</th>
<th>Model</th>
<th>Price</th>
<th>Quantity</th>
<th>Subtotal</th>
<th>Action</th>
</tr>
<%
double total=0;
boolean found=false;
try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    try(Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hellomobile","root","");
        PreparedStatement ps=con.prepareStatement(
        "SELECT c.product_id,c.qty,h.brand,h.model,h.price FROM cart c JOIN hello h ON c.product_id=h.id WHERE c.uname=?")){
        ps.setString(1,uname);
        try(ResultSet rs=ps.executeQuery()){
            while(rs.next()){
                found=true;
                double subtotal=rs.getDouble("price")*rs.getInt("qty");
                total+=subtotal;
%>
<tr>
<td><%=rs.getString("product_id")%></td>
<td><%=rs.getString("brand")%></td>
<td><%=rs.getString("model")%></td>
<td><%=rs.getDouble("price")%></td>
<td><%=rs.getInt("qty")%></td>
<td><%=subtotal%></td>
<td>
<form method="post">
<input type="hidden" name="deleteid" value="<%=rs.getString("product_id")%>">
<button type="submit">REMOVE</button>
</form>
</td>
</tr>
<%
            }
        }
    }
}catch(Exception e){
    out.println("<h3>Error: "+e.getMessage()+"</h3>");
}
%>
</table>
<h3>Total Amount: Rs. <%=total%></h3>
<%
if(found){
%>
<a href="checkout.jsp">PLACE ORDER</a>
<%
}else{
    out.println("<h3>Your Cart is Empty!</h3>");
}
%>
<br><br>
<a href="viewproducts.jsp">CONTINUE SHOPPING</a><br><br>
<a href="userhome.jsp">BACK TO USER HOME</a>
</body>
</html>