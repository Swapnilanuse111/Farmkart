<%@ page import="java.util.*" %>
<%@ page import="cn.ecommerce.model.*" %>
<%@ page import="cn.ecommerce.dao.*" %>
<%@ page import="cn.ecommerce.connection.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    // 🛠️ Get logged-in user
    User auth = (User) request.getSession().getAttribute("auth");
    if (auth != null) {
        request.setAttribute("auth", auth);
    } else {
        response.sendRedirect("login.jsp"); // Redirect if not logged in
        return;
    }

    // 🛠️ Fetch user orders dynamically
    OrderDao orderDao  = new OrderDao();
    List<Order> orderList = orderDao.userOrders(auth.getId());

    // 🛠️ Calculate total price dynamically
    double totalAmount = 0;
    for (Order o : orderList) {
        totalAmount += o.getPrice(); 
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Payment Checkout</title>
    <%@ include file="include/header.jsp" %>
    <style>
        .payment-container {
            max-width: 700px;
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
        <div class="payment-container">
            <h2 class="text-center">Payment Checkout</h2>
            <hr>

            <table class="table table-bordered">
                <thead>
                    <tr>
                        <th>Product</th>
                        <th>Category</th>
                        <th>Price</th>
                        <th>Quantity</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        for (Order o : orderList) {
                    %>
                    <tr>
                        <td><%= o.getName() %></td>
                        <td><%= o.getCategory() %></td>
                        <td>Rs<%= o.getPrice() %></td>
                        <td><%= o.getQuantity() %></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>

            <div class="mb-3">
                <label class="form-label">Total Amount:</label>
                <span id="totalAmount" class="fw-bold">Rs<%= totalAmount %></span>
                <input type="hidden" id="finalAmount" name="amount" value="<%= totalAmount %>">
            </div>

            <form action="PaymentServlet" method="post">
                <input type="hidden" name="userId" value="<%= auth.getId() %>">
                <input type="hidden" name="amount" value="<%= totalAmount %>">

                <div class="mb-3">
                    <label class="form-label">Select Payment Method:</label>
                    <select name="paymentMethod" class="form-control" required>
                        <option value="CashOnDelivery">Cash On Delivery</option>
                       
                    </select>
                </div>

                <div class="mb-3">
                    <label class="form-label">Billing Address:</label>
                    <input type="text" name="billingAddress" class="form-control" required>
                </div>

                <button type="submit" class="btn btn-primary w-100">Proceed to Payment</button>
                
            </form>
        </div>
    </div>

    <%@ include file="include/footer.jsp" %>
</body>
</html>
