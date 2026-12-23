<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
if(session.getAttribute("user")==null){
    response.sendRedirect("ulogin.jsp");
    return;
}
String uname=(String)session.getAttribute("user");
Connection con=null;
try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hellomobile","root","");
    con.setAutoCommit(false);
    double total=0;
    boolean found=false;
    try(PreparedStatement ps=con.prepareStatement(
        "SELECT c.product_id,c.qty,h.price,h.qty AS stock FROM cart c JOIN hello h ON c.product_id=h.id WHERE c.uname=? FOR UPDATE")){
        ps.setString(1,uname);
        try(ResultSet rs=ps.executeQuery()){
            while(rs.next()){
                found=true;
                int cartqty=rs.getInt("qty");
                int stock=rs.getInt("stock");
                if(cartqty>stock){
                    throw new Exception("Insufficient Stock for Product ID: "+rs.getString("product_id"));
                }
                total+=rs.getDouble("price")*cartqty;
            }
        }
    }
    if(!found){
        throw new Exception("Your Cart is Empty!");
    }
    int orderid=0;
    try(PreparedStatement ps=con.prepareStatement(
        "INSERT INTO orders(uname,total_amount) VALUES(?,?)",
        Statement.RETURN_GENERATED_KEYS)){
        ps.setString(1,uname);
        ps.setDouble(2,total);
        ps.executeUpdate();
        try(ResultSet rs=ps.getGeneratedKeys()){
            if(rs.next()) orderid=rs.getInt(1);
        }
    }
    if(orderid==0){
        throw new Exception("Order Creation Failed!");
    }
    try(PreparedStatement ps=con.prepareStatement(
        "SELECT c.product_id,c.qty,h.brand,h.model,h.price FROM cart c JOIN hello h ON c.product_id=h.id WHERE c.uname=?")){
        ps.setString(1,uname);
        try(ResultSet rs=ps.executeQuery()){
            while(rs.next()){
                try(PreparedStatement item=con.prepareStatement(
                    "INSERT INTO order_items(order_id,product_id,brand,model,price,qty) VALUES(?,?,?,?,?,?)")){
                    item.setInt(1,orderid);
                    item.setString(2,rs.getString("product_id"));
                    item.setString(3,rs.getString("brand"));
                    item.setString(4,rs.getString("model"));
                    item.setDouble(5,rs.getDouble("price"));
                    item.setInt(6,rs.getInt("qty"));
                    item.executeUpdate();
                }
                try(PreparedStatement stock=con.prepareStatement(
                    "UPDATE hello SET qty=qty-? WHERE id=? AND qty>=?")){
                    int q=rs.getInt("qty");
                    stock.setInt(1,q);
                    stock.setString(2,rs.getString("product_id"));
                    stock.setInt(3,q);
                    if(stock.executeUpdate()==0){
                        throw new Exception("Stock Update Failed!");
                    }
                }
            }
        }
    }
    try(PreparedStatement ps=con.prepareStatement("DELETE FROM cart WHERE uname=?")){
        ps.setString(1,uname);
        ps.executeUpdate();
    }
    con.commit();
%>
<!DOCTYPE html>
<html>
<head><title>Order Success</title><link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>
<body>
<header class="site-header">
  <a class="brand" href="home.jsp">
    <img src="${pageContext.request.contextPath}/hellologo.jpg" alt="Hello Mobile logo">
    <span class="brand-copy"><strong>HELLO MOBILE</strong><span>Mobiles &amp; Laptops</span></span>
  </a>
  <a class="header-link" href="home.jsp">Home</a>
</header>

<h2>ORDER SUCCESSFULLY PLACED!</h2>
<h3>Order ID: <%=orderid%></h3>
<h3>Total Amount: Rs. <%=total%></h3>
<a href="myorders.jsp">MY ORDERS</a><br><br>
<a href="userhome.jsp">USER HOME</a>
</body>
</html>
<%
}catch(Exception e){
    if(con!=null){
        try{
            con.rollback();
        }catch(Exception ex){}
    }
    out.println("<h3>Order Failed: "+e.getMessage()+"</h3>");
    out.println("<a href='cart.jsp'>BACK TO CART</a>");
}finally{
    if(con!=null){
        try{
            con.setAutoCommit(true);
            con.close();
        }catch(Exception e){}
    }
}
%>