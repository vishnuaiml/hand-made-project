
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<title>Update Product</title>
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
<center>
<h2>UPDATE PRODUCT</h2>
<form method="GET">
    Enter Product ID:
    <input type="text" name="searchid" required>
    <button type="submit">SEARCH</button>
</form>
<br><center>
<%
String searchid=request.getParameter("searchid");
if(searchid!=null && !searchid.trim().isEmpty()){
    try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url="jdbc:mysql://localhost:3306/hellomobile";
        String username="root";
        String password="";
        try(Connection con=DriverManager.getConnection(url,username,password);
            PreparedStatement ps=con.prepareStatement("SELECT * FROM hello WHERE id=?")){
            ps.setString(1,searchid);
            try(ResultSet rs=ps.executeQuery()){
                if(rs.next()){
%>

<form method="POST"><center>
<table>
<tr>
<th>Product Category:</th>
<td>
<select name="category" required>
<option value="Mobile" <%=rs.getString("category").equals("Mobile")?"selected":""%>>Mobile</option>
<option value="Laptop" <%=rs.getString("category").equals("Laptop")?"selected":""%>>Laptop</option>
</select>
</td>
</tr>
<tr>
<th>Product ID:</th>
<td><input type="text" name="id" value="<%=rs.getString("id")%>" required></td>
</tr>
<tr>
<th>Product Brand:</th>
<td><input type="text" name="brand" value="<%=rs.getString("brand")%>" required></td>
</tr>
<tr>
<th>Product Model:</th>
<td><input type="text" name="model" value="<%=rs.getString("model")%>" required></td>
</tr>
<tr>
<th>Product Price:</th>
<td><input type="number" name="price" step="0.01" min="0" value="<%=rs.getDouble("price")%>" required></td>
</tr>
<tr>
<th>Product Quantity:</th>
<td><input type="number" name="qty" min="0" value="<%=rs.getInt("qty")%>" required></td>
</tr>
</table>
<input type="hidden" name="oldid" value="<%=rs.getString("id")%>">
<br>
<button type="submit" name="update">UPDATE PRODUCT</button>
</center>
</form>

<%
                }else{
                    out.println("<h3>Product ID Not Found!</h3>");
                }
            }
        }
    }catch(Exception e){
        out.println("<h3>Error: "+e.getMessage()+"</h3>");
    }
}
%>
<%
if("POST".equalsIgnoreCase(request.getMethod())){
    String oldid=request.getParameter("oldid");
    String id=request.getParameter("id");
    String category=request.getParameter("category");
    String brand=request.getParameter("brand");
    String model=request.getParameter("model");
    try{
        double price=Double.parseDouble(request.getParameter("price"));
        int qty=Integer.parseInt(request.getParameter("qty"));
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url="jdbc:mysql://localhost:3306/hellomobile";
        String username="root";
        String password="";
        try(Connection con=DriverManager.getConnection(url,username,password);
            PreparedStatement ps=con.prepareStatement(
            "UPDATE hello SET category=?,id=?,brand=?,model=?,price=?,qty=? WHERE id=?")){
            ps.setString(1,category);
            ps.setString(2,id);
            ps.setString(3,brand);
            ps.setString(4,model);
            ps.setDouble(5,price);
            ps.setInt(6,qty);
            ps.setString(7,oldid);
            int res=ps.executeUpdate();
            if(res>0){
                out.println("<h3>Successfully Updated the Product!</h3>");
            }else{
                out.println("<h3>Product Update Failed!</h3>");
            }
        }
    }catch(SQLIntegrityConstraintViolationException e){
        out.println("<h3>Product ID Already Exists!</h3>");
    }catch(Exception e){
        out.println("<h3>Error: "+e.getMessage()+"</h3>");
    }
}
%>
<center>
<br>
<a href="admin.jsp">BACK TO ADMIN HOME</a>
</center>
</body>
</html>