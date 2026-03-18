<%@ page import="java.util.*" %>
<%@ page import="cn.ecommerce.model.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%
    	User auth=(User) request.getSession().getAttribute("auth");
    	if(auth !=null)
    	{
    		request.setAttribute("auth", auth);
    	}
    	
    	ArrayList<Cart> cart_list=(ArrayList<Cart>) session.getAttribute("cart-list");
    	if(cart_list!=null)
    	{
    		request.setAttribute("cart_list", cart_list);
    		
    	}
    %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Farmkart Register</title>
</head>
	<%@include file="include/header.jsp" %>
<body>
	<%@ include file="include/nav.jsp" %>
	<div class="container">
		<div class="card w-50 mx-auto my-5">
			<div class="card-header text-center">User Register</div>
			<div class="card-body">
				<form action="user-register" method="post">
					
					<div class="form-group">
						<label>Name </label>
						<input type="text" class="form-control" name="login-name"
							placeholder="Enter Your Name" required>
					</div>
					
					<div class="form-group">
						<label>Email Address </label>
						<input type="email" class="form-control" name="login-email"
							placeholder="Enter Your Email" required>
					</div>
					
					<div class="form-group">
						<label>Password</label>
						<input type="password" class="form-control" name="login-password"
							placeholder="********" required>
					</div>
					
					<div class="form-group">
						<label>Address </label>
						<input type="text" class="form-control" name="login-address"
							placeholder="Enter Your Address" required>
					</div>
					
					<div class="text-center">
						<button type="submit" class="btn btn-primary">Register</button>
					</div>
				</form>
			</div>
		</div>
	</div>
	
	
	<%@include file="include/footer.jsp"%>
</body>
</html>