<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
if(session.getAttribute("user")==null){
    response.sendRedirect("userlogin.jsp");
    return;
}
if(!"POST".equalsIgnoreCase(request.getMethod())){
    response.sendRedirect("userhome.jsp");
    return;
}
String uname=(String)session.getAttribute("user");
String product_id=request.getParameter("product_id");
try{
    int qty=Integer.parseInt(request.getParameter("qty"));
    if(qty<=0) throw new Exception("Invalid Quantity!");
    Class.forName("com.mysql.cj.jdbc.Driver");
    try(Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/hellomobile","root","")){
        con.setAutoCommit(false);
        try{
            int stock=0;
            try(PreparedStatement ps=con.prepareStatement("SELECT qty FROM hello WHERE id=? FOR UPDATE")){
                ps.setString(1,product_id);
                try(ResultSet rs=ps.executeQuery()){
                    if(rs.next()){
                        stock=rs.getInt("qty");
                    }else{
                        throw new Exception("Product Not Found!");
                    }
                }
            }
            int oldqty=0;
            try(PreparedStatement ps=con.prepareStatement("SELECT qty FROM cart WHERE uname=? AND product_id=?")){
                ps.setString(1,uname);
                ps.setString(2,product_id);
                try(ResultSet rs=ps.executeQuery()){
                    if(rs.next()) oldqty=rs.getInt("qty");
                }
            }
            if(qty+oldqty>stock){
                throw new Exception("Insufficient Stock! Available: "+stock);
            }
            if(oldqty>0){
                try(PreparedStatement ps=con.prepareStatement("UPDATE cart SET qty=? WHERE uname=? AND product_id=?")){
                    ps.setInt(1,qty+oldqty);
                    ps.setString(2,uname);
                    ps.setString(3,product_id);
                    ps.executeUpdate();
                }
            }else{
                try(PreparedStatement ps=con.prepareStatement("INSERT INTO cart(uname,product_id,qty) VALUES(?,?,?)")){
                    ps.setString(1,uname);
                    ps.setString(2,product_id);
                    ps.setInt(3,qty);
                    ps.executeUpdate();
                }
            }
            con.commit();
            out.println("<h3>Product Successfully Added to Cart!</h3>");
        }catch(Exception e){
            con.rollback();
            out.println("<h3>Error: "+e.getMessage()+"</h3>");
        }
    }
}catch(Exception e){
    out.println("<h3>Error: "+e.getMessage()+"</h3>");
}
%>
<br>
<a href="viewproducts.jsp">CONTINUE SHOPPING</a><br><br>
<a href="cart.jsp">VIEW MY CART</a><br><br>
<a href="userhome.jsp">USER HOME</a>
</body>
</html>