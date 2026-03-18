<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%@ page import="cn.ecommerce.model.*" %>
<%@ page import="cn.ecommerce.connection.DbCon" %>
<%@ page import="cn.ecommerce.dao.OrderDao" %>

<%
    User auth = (User) request.getSession().getAttribute("auth");
    List<Order> orders = null;

    if (auth != null) {
        request.setAttribute("auth", auth);
        OrderDao orderDao = new OrderDao();
        orders = orderDao.userOrders(auth.getId());
    } else {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Order Success</title>
    <%@ include file="include/header.jsp" %>
</head>
<body>
    <%@ include file="include/nav.jsp" %>

    <div class="container text-center my-5">
        <div class="card w-50 mx-auto shadow-lg p-4">
            <h2 class="text-success">Order Placed Successfully!</h2>
            <p class="lead">Thank you, <strong><%= auth.getName() %></strong>, for your purchase.</p>

            <div class="order-summary mt-3">
                <h5 class="text-primary">Order Summary</h5>
                <table class="table table-bordered mt-3">
                    <thead>
                        <tr>
                            <th>Order ID</th>
                            <th>Product</th>
                            <th>Quantity</th>
                            <th>Price</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            double totalAmount = 0;
                            if (orders != null) {
                                for (Order o : orders) {
                                    totalAmount += o.getPrice();
                        %>
                        <tr>
                            <td><%= o.getOrderId() %></td>
                            <td><%= o.getName() %></td>
                            <td><%= o.getQuantity() %></td>
                            <td>Rs <%= o.getPrice() %></td>
                        </tr>
                        <% 
                                }
                            }
                        %>
                        <tr class="table-success">
                            <td colspan="3"><strong>Total Amount</strong></td>
                            <td><strong>Rs <%= totalAmount %></strong></td>
                            <a href="SalesReportServlet" class="btn btn-primary">Download Payment Receipt (PDF)</a>
                            
                        </tr>
                    </tbody>
                </table>
            </div>

            <p>You can check your full order details in the <a href="order.jsp">Orders</a> section.</p>
            <a href="index.jsp" class="btn btn-primary">Continue Shopping</a>
        </div>
    </div>

    <%@ include file="include/footer.jsp" %>
</body>
</html>
