<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<title>Add Product</title>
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

<h1>HELLO MOBILE</h1>
<h2>ADD PRODUCT</h2>
<form method="POST">
<table>
<tr>
<th>Product Category:</th>
<td>
<select name="category" required>
<option value="">Select Category</option>
<option value="Mobile">Mobile</option>
<option value="Laptop">Laptop</option>
</select>
</td>
</tr>
<tr>
<th>Product ID:</th>
<td><input type="text" name="id" required></td>
</tr>
<tr>
<th>Product Brand:</th>
<td><input type="text" name="brand" required></td>
</tr>
<tr>
<th>Product Model:</th>
<td><input type="text" name="model" required></td>
</tr>
<tr>
<th>Product Price:</th>
<td><input type="number" name="price" step="0.01" min="0" required></td>
</tr>
<tr>
<th>Product Quantity:</th>
<td><input type="number" name="qty" min="0" required></td>
</tr>
</table>
<br>
<button type="submit">ADD PRODUCT</button>
</form>
<br>
<a href="admin.jsp">BACK TO ADMIN HOME</a>
<%
if("POST".equalsIgnoreCase(request.getMethod())){
    String category=request.getParameter("category");
    String id=request.getParameter("id");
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
        	    PreparedStatement ps=con.prepareStatement("INSERT INTO hello(category,id,brand,model,price,qty) VALUES(?,?,?,?,?,?)")){
        	    ps.setString(1,category);
        	    ps.setString(2,id);
        	    ps.setString(3,brand);
        	    ps.setString(4,model);
        	    ps.setDouble(5,price);
        	    ps.setInt(6,qty);
        	    int res=ps.executeUpdate();
        	    if(res>0){
        	        out.println("<h3>Successfully Inserted the Product!</h3>");
        	    }else{
        	        out.println("<h3>Error in Inserting Product</h3>");
        	    }
        	}
    }catch(SQLIntegrityConstraintViolationException e){
        out.println("<h3>Product Model Already Exists!</h3>");
    }catch(Exception e) {
        out.println("<h3>Error: "+e.getMessage()+"</h3>");
    }
}
%>
</body>
</html>



