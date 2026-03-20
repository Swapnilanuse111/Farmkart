<%@ page import="cn.ecommerce.dao.ProductDao" %>
<%@ page import="cn.ecommerce.connection.DbCon" %>
<%@ page import="cn.ecommerce.model.*" %>
<%@ page import="java.util.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    User auth = (User) session.getAttribute("auth");
    if (auth != null) {
        request.setAttribute("auth", auth);
    }

    ProductDao pd = new ProductDao();
    List<Product> products;

    // Get search parameters
    String keyword = request.getParameter("q");
    String category = request.getParameter("category");

    if (keyword != null && !keyword.trim().isEmpty()) {
        // Perform search
        products = pd.searchProducts(keyword, category);
    } else {
        // No search: show all products
        products = pd.getAllProducts();
    }

    ArrayList<Cart> cart_list = (ArrayList<Cart>) session.getAttribute("cart-list");
    if (cart_list == null) cart_list = new ArrayList<>();
    request.setAttribute("cart_list", cart_list);
%>
<!DOCTYPE html>
<html>
<head>
    <title>Welcome to Farmkart</title>
    <%@include file="include/header.jsp" %>
    <style>
        .card { transition: transform 0.2s; }
        .card:hover { transform: scale(1.05); box-shadow: 0 4px 8px rgba(0,0,0,0.2); }
    </style>
</head>
<body>
    <%@ include file="include/nav.jsp" %>


           
        </form>
    </div>

<!-- Categories Section with Icons and Hover Effects -->
<div class="container mt-5">
    <h3 class="text-center mb-4 section-title">Categories</h3>
    <div class="row g-4">
        <!-- Category Card 1 -->
        <div class="col-md-3 col-sm-6">
            <a href="agri-products.jsp?cat=Vegetable Seeds" class="text-decoration-none">
                <div class="category-card">
                    <div class="icon-wrapper">
                        <i class="fas fa-seedling"></i>
                    </div>
                    <h5>Vegetable Seeds</h5>
                    <p class="text-muted">भाजीपाला बियाणे</p>
                </div>
            </a>
        </div>
        <!-- Category Card 2 -->
        <div class="col-md-3 col-sm-6">
            <a href="agri-products.jsp?cat=Fruit Seeds" class="text-decoration-none">
                <div class="category-card">
                    <div class="icon-wrapper">
                        <i class="fas fa-apple-alt"></i>
                    </div>
                    <h5>Fruit Seeds</h5>
                    <p class="text-muted">फळबागा बियाणे</p>
                </div>
            </a>
        </div>
        <!-- Category Card 3 -->
        <div class="col-md-3 col-sm-6">
            <a href="agri-products.jsp?cat=Flower Seeds" class="text-decoration-none">
                <div class="category-card">
                    <div class="icon-wrapper">
                        <i class="fas fa-flower"></i>
                    </div>
                    <h5>Flower Seeds</h5>
                    <p class="text-muted">फुलझाडे बियाणे</p>
                </div>
            </a>
        </div>
        <!-- Category Card 4 -->
        <div class="col-md-3 col-sm-6">
            <a href="agri-products.jsp?cat=Exotic & Herbs" class="text-decoration-none">
                <div class="category-card">
                    <div class="icon-wrapper">
                        <i class="fas fa-leaf"></i>
                    </div>
                    <h5>Exotic & Herbs</h5>
                    <p class="text-muted">विदेशी आणि औषधी वनस्पती</p>
                </div>
            </a>
        </div>
        <!-- Category Card 5 -->
        <div class="col-md-3 col-sm-6">
            <a href="agri-products.jsp?cat=Home Garden Seeds" class="text-decoration-none">
                <div class="category-card">
                    <div class="icon-wrapper">
                        <i class="fas fa-home"></i>
                    </div>
                    <h5>Home Garden Seeds</h5>
                    <p class="text-muted">घरगृही बागायती बियाणे</p>
                </div>
            </a>
        </div>
        <!-- Category Card 6 -->
        <div class="col-md-3 col-sm-6">
            <a href="agri-products.jsp?cat=Forest Seeds" class="text-decoration-none">
                <div class="category-card">
                    <div class="icon-wrapper">
                        <i class="fas fa-tree"></i>
                    </div>
                    <h5>Forest Seeds</h5>
                    <p class="text-muted">वन बियाणे</p>
                </div>
            </a>
        </div>
        <!-- Category Card 7 -->
        <div class="col-md-3 col-sm-6">
            <a href="agri-products.jsp?cat=Pesticides/Fertilizers" class="text-decoration-none">
                <div class="category-card">
                    <div class="icon-wrapper">
                        <i class="fas fa-flask"></i>
                    </div>
                    <h5>Pesticides/Fertilizers</h5>
                    <p class="text-muted">कीटकनाशके / खते</p>
                </div>
            </a>
        </div>
        <!-- Category Card 8 -->
        <div class="col-md-3 col-sm-6">
            <a href="agri-products.jsp?cat=Accessories" class="text-decoration-none">
                <div class="category-card">
                    <div class="icon-wrapper">
                        <i class="fas fa-tools"></i>
                    </div>
                    <h5>Accessories</h5>
                    <p class="text-muted">अंक्सेसरीज</p>
                </div>
            </a>
        </div>
    </div>
</div>

    <!-- Product Listing -->
    <div class="container">
        <% if (keyword != null && !keyword.trim().isEmpty()) { %>
            <h5 class="my-3">Search results for "<%= keyword %>"</h5>
        <% } %>
        <div class="card-header my-3">All Products</div>
        <div class="row">
            <% if (!products.isEmpty()) {
                for (Product p : products) { %>
                    <div class="col-md-3 my-3">
                        <div class="card w-100">
                            <img class="card-img-top" src="images/<%= p.getImage() %>" alt="<%= p.getName() %>">
                            <div class="card-body">
                                <h5 class="card-title"><%= p.getName() %></h5>
                                <h6 class="price">Price : <%= p.getPrice() %> Rs/<%= p.getUnits() %></h6>
                                <h6 class="category">Category : <%= p.getCategory() %></h6>

                                <div class="mt-3 d-flex justify-content-between align-items-center">
                                    <% 
                                        String benefits = p.getBenefits();
                                        if (benefits != null && !benefits.trim().isEmpty()) { 
                                    %>
                                        <button type="button" class="btn btn-sm btn-outline-primary" 
                                                data-toggle="modal" 
                                                data-target="#benefitsModal<%= p.getId() %>">
                                            <i class="fas fa-info-circle"></i> Benefits
                                        </button>
                                    <% } %>

                                    <a href="AddToCartServlet?id=<%= p.getId() %>&type=regular" class="btn btn-dark">Add Cart</a>
                                    <a href="OrderNowServlet?quantity=1&id=<%=p.getId()%>" class="btn btn-success">Buy</a>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Modal for this product -->
                    <div class="modal fade" id="benefitsModal<%= p.getId() %>" tabindex="-1" role="dialog">
                        <div class="modal-dialog" role="document">
                            <div class="modal-content">
                                <div class="modal-header">
                                    <h5 class="modal-title"><%= p.getName() %> – Benefits</h5>
                                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                        <span aria-hidden="true">&times;</span>
                                    </button>
                                </div>
                                <div class="modal-body">
                                    <%= benefits %>
                                </div>
                                <div class="modal-footer">
                                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                                </div>
                            </div>
                        </div>
                    </div>
            <%  }
            } else { %>
                <div class="col-12 text-center">
                    <h4>No products available.</h4>
                </div>
            <% } %>
        </div>
    </div>
    <%@include file="include/footer.jsp" %>
</body>
</html>s