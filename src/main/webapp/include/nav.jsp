<%@ page import="cn.ecommerce.model.User" %> <!-- optional -->
<nav class="navbar navbar-expand-lg navbar-light bg-light">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">Farmkart</a>
        <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent"
            aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarSupportedContent">
            <ul class="navbar-nav ml-auto">
                <li class="nav-item active">
                    <a class="nav-link" href="index.jsp">Home</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="cart.jsp">Cart<span class="badge badge-danger">${ cart_list.size() }</span></a>
                </li>

                <!-- NEW: Agri Products link -->
                <li class="nav-item">
                    <a class="nav-link" href="agri-products.jsp">Agri Products</a>
                </li>
              

                <% if (session.getAttribute("auth") != null) { %>
                    <li class="nav-item"><a class="nav-link" href="order.jsp">Orders</a></li>
                    <li class="nav-item"><a class="nav-link" href="sell.jsp">Sell</a></li>
                    <li class="nav-item"><a class="nav-link" href="log-out">Logout</a></li>
                <% } else { %>
                    <li class="nav-item"><a class="nav-link" href="login.jsp">Login</a></li>
                <% } %>
            </ul>
        </div>
    </div>
</nav>