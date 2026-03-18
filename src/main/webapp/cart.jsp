<%@ page import="java.util.*, cn.ecommerce.model.*" %>
<%
    User auth = (User) session.getAttribute("auth");
    if (auth == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    ArrayList<Cart> cartList = (ArrayList<Cart>) session.getAttribute("cart-list");
    if (cartList == null) cartList = new ArrayList<>();

    // Remove any items with null price (just in case – after Product change, price can't be null)
    ArrayList<Cart> validCart = new ArrayList<>();
    double total = 0;
    for (Cart c : cartList) {
        // price is now primitive, but we still check for old Double objects that may be null
        if (c.getPrice() != 0 || c.getPrice() > 0) { // price will never be null now, but old objects might be null
            validCart.add(c);
            total += c.getPrice() * c.getQuantity();
        }
    }
    session.setAttribute("cart-list", validCart);
    cartList = validCart;

    java.text.DecimalFormat dcf = new java.text.DecimalFormat("#.##");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Shopping Cart</title>
    <%@include file="include/header.jsp" %>
    <style>
        .table tbody td { vertical-align: middle; }
        .btn-incre, .btn-decre { box-shadow: none; font-size: 1.2rem; }
    </style>
</head>
<body>
    <%@include file="include/nav.jsp" %>

    <div class="container">
        <div class="d-flex py-3">
            <h3>Total Price: $<%= dcf.format(total) %></h3>
            <a class="mx-3 btn btn-primary" href="CheckOutServlet">Check Out</a>
        </div>
        <table class="table table-light">
            <thead>
                <tr>
                    <th>Name</th>
                    <th>Category</th>
                    <th>Price</th>
                    <th>Quantity</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <% if (!cartList.isEmpty()) {
                    for (Cart c : cartList) { %>
                <tr>
                    <td><%= c.getName() %></td>
                    <td><%= c.getCategory() %></td>
                    <td>$<%= dcf.format(c.getPrice()) %></td>
                    <td>
                        <form action="OrderNowServlet" method="post" class="form-inline">
                            <input type="hidden" name="id" value="<%= c.getId() %>">
                            <div class="d-flex align-items-center">
                                <a class="btn btn-sm btn-decre" href="QuantityIncDecServlet?action=dec&id=<%= c.getId() %>">-</a>
                                <input type="text" name="quantity" class="form-control w-25 mx-1 text-center" value="<%= c.getQuantity() %>" readonly>
                                <a class="btn btn-sm btn-incre" href="QuantityIncDecServlet?action=inc&id=<%= c.getId() %>">+</a>
                                <button type="submit" class="btn btn-sm btn-success ml-2">Buy</button>
                            </div>
                        </form>
                    </td>
                    <td><a class="btn btn-sm btn-danger" href="RemoveFromCart?id=<%= c.getId() %>">Remove</a></td>
                </tr>
                <% }
                } else { %>
                <tr><td colspan="5" class="text-center">Your cart is empty.</td></tr>
                <% } %>
            </tbody>
        </table>
    </div>

    <%@include file="include/footer.jsp" %>
</body>
</html>