<%@ page import="java.util.*" %>
<%@ page import="cn.ecommerce.model.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    User auth = (User) session.getAttribute("auth");
    if (auth == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Sell Product - Farmkart</title>
    <%@ include file="include/header.jsp" %>
    <style>
        .sell-container {
            max-width: 600px;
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
        <div class="sell-container">
            <h2 class="text-center">Sell a Product</h2>
            <hr>
            <%-- Display success/error message if present --%>
            <% String message = (String) request.getAttribute("message");
               if (message != null) { %>
                <div class="alert alert-info"><%= message %></div>
            <% } %>

            <form action="SellServlet" method="post" enctype="multipart/form-data">
                <div class="mb-3">
                    <label class="form-label">Product Name:</label>
                    <input type="text" name="name" class="form-control" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Category:</label>
                    <input type="text" name="category" class="form-control" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Price (Rs):</label>
                    <input type="number" name="price" class="form-control" step="0.01" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Units:</label>
                    <select name="units" class="form-control" required>
                        <option value="" disabled selected>Select unit</option>
                        <option value="kg">kg</option>
                        <option value="litre">litre</option>
                        <option value="dozen">dozen</option>
                        <option value="piece">piece</option>
                    </select>
                </div>
                <div class="mb-3">
    <label class="form-label">Benefits (Why buy this?):</label>
    <textarea name="benefits" class="form-control" rows="3" 
              placeholder="e.g., Rich in vitamins, organic, fresh from farm..." required></textarea>
</div>
                <div class="mb-3">
                    <label class="form-label">Upload Image:</label>
                    <input type="file" name="image" class="form-control" accept="image/*" required>
                </div>
                <button type="submit" class="btn btn-success w-100">List Product</button>
            </form>
        </div>
    </div>

    <%@ include file="include/footer.jsp" %>
</body>
</html>