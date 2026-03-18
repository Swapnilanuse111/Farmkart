<%@ page import="java.util.*" %>
<%@ page import="cn.ecommerce.model.*" %>
<%@ page import="cn.ecommerce.dao.*" %>
<%@ page import="cn.ecommerce.connection.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    // ✅ Ensure the seller is logged in
    User auth = (User) request.getSession().getAttribute("auth");
    if (auth == null || equals("seller")) {
        response.sendRedirect("login.jsp");
        return;
    }

    // ✅ Fetch products added by the seller
ProductDao productDao = new ProductDao();
List<Product> sellerProducts = productDao.getProductsBySeller(auth.getId());
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Seller Dashboard</title>
    <%@ include file="include/header.jsp" %>
    <style>
        .dashboard-container {
            max-width: 900px;
            margin: auto;
            background: #fff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
        }
    </style>
</head>
<body>
    <%@ include file="include/nav.jsp" %>

    <div class="container">
        <div class="dashboard-container">
            <h2 class="text-center">Seller Dashboard</h2>
            <hr>

            <div class="mb-3">
                <a href="sell.jsp" class="btn btn-success">➕ Add New Product</a>
            </div>

            <%-- ✅ Show success/error messages --%>
            <% if (request.getParameter("success") != null) { %>
                <div class="alert alert-success"><%= request.getParameter("success") %></div>
            <% } %>
            <% if (request.getParameter("error") != null) { %>
                <div class="alert alert-danger"><%= request.getParameter("error") %></div>
            <% } %>

            <%-- ✅ Display seller's products --%>
            <table class="table table-bordered">
                <thead>
                    <tr>
                        <th>Image</th>
                        <th>Product</th>
                        <th>Category</th>
                        <th>Price</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Product p : sellerProducts) { %>
                    <tr>
                        <td><img src="product-images/<%= p.getImage() %>" width="50"></td>
                        <td><%= p.getName() %></td>
                        <td><%= p.getCategory() %></td>
                        <td>$<%= p.getPrice() %></td>
                        <td>
                            <a href="edit-product.jsp?id=<%= p.getId() %>" class="btn btn-warning btn-sm">✏️ Edit</a>
                            <a href="DeleteProductServlet?id=<%= p.getId() %>" class="btn btn-danger btn-sm">🗑️ Delete</a>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>

        </div>
    </div>

    <%@ include file="include/footer.jsp" %>
</body>
</html>
