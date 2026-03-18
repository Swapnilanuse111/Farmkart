<%@ page import="cn.ecommerce.dao.AgriProductDao" %>
<%@ page import="cn.ecommerce.model.AgriProduct" %>
<%@ page import="cn.ecommerce.connection.DbCon" %>
<%@ page import="cn.ecommerce.model.*" %>
<%@ page import="java.util.*" %>
<%@ page import="java.util.Arrays" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>


<%
    User auth = (User) session.getAttribute("auth");
    if (auth != null) {
        request.setAttribute("auth", auth);
    }

    String selectedCategory = request.getParameter("cat");

    List<String> allAgriCategories = Arrays.asList(
        "Vegetable Seeds / भाजीपाला बियाणे",
        "Fruit Seeds / फळांचे बियाणे",
        "Flower Seeds / फुलांचे बीज",
        "Exotic & Herbs / विदेशी आणि औषधी वनस्पती",
        "Home Garden Seeds / घरगुती बागेच्या बिया",
        "Forest Seeds / वन बियाणे"
    );

    List<String> englishCategories = Arrays.asList(
        "Vegetable Seeds",
        "Fruit Seeds",
        "Flower Seeds",
        "Exotic & Herbs",
        "Home Garden Seeds",
        "Forest Seeds"
    );
    

    // ✅ Use AgriProductDao (not ProductDao)
 	 AgriProductDao apdao = new AgriProductDao();
    List<AgriProduct> agriProducts;   // ✅ Correct type

    if (selectedCategory != null && !selectedCategory.trim().isEmpty()) {
        agriProducts = apdao.getProductsByCategory(selectedCategory);
    } else {
        agriProducts = apdao.getProductsByCategories(englishCategories);
    }

    // Cart badge handling
    ArrayList<Cart> cart_list = (ArrayList<Cart>) session.getAttribute("cart-list");
    if (cart_list == null) cart_list = new ArrayList<>();
    request.setAttribute("cart_list", cart_list);
%>
<!DOCTYPE html>
<html>
<head>
    <title>Agricultural Products - Farmkart</title>
    <%@include file="include/header.jsp" %>
    <style>
        .sidebar {
            background-color: #f8f9fa;
            padding: 15px;
            border-radius: 5px;
        }
        .sidebar a {
            display: block;
            padding: 8px 10px;
            color: #333;
            text-decoration: none;
            border-bottom: 1px solid #ddd;
        }
        .sidebar a:hover, .sidebar a.active {
            background-color: #007bff;
            color: white;
        }
        .card-img-top {
            width: 100%;
            height: 200px;
            object-fit: cover;
        }
        .card { height: 100%; }
    </style>
</head>
<body>
    <%@ include file="include/nav.jsp" %>

    <div class="container mt-3">
        <div class="row">
            <!-- Sidebar with categories -->
            <div class="col-md-3">
                <div class="sidebar">
                    <h5>Categories</h5>
                    <% for (String cat : allAgriCategories) {
                        String engCat = cat.split(" / ")[0];
                        String active = engCat.equals(selectedCategory) ? "active" : "";
                    %>
                        <a href="agri-products.jsp?cat=<%= java.net.URLEncoder.encode(engCat, "UTF-8") %>" class="<%= active %>"><%= cat %></a>
                    <% } %>
                  
                 
                </div>
            </div>

            <!-- Main product area -->
            <div class="col-md-9">
                <div class="card-header my-3">
                    <%= selectedCategory != null ? selectedCategory : "All Agricultural Products" %>
                </div>
                <div class="row">
                    <% if (!agriProducts.isEmpty()) {
                        for (Product p : agriProducts) {   // s AgriProduct is a Product
                    %>
                            <div class="col-md-4 my-3">
                                <div class="card w-100">
                                    <img class="card-img-top" src="images/<%= p.getImage() %>" alt="<%= p.getName() %>">
                                    <div class="card-body">
                                        <h5 class="card-title"><%= p.getName() %></h5>
                                        <h6 class="price">Price : <%= p.getPrice() %> Rs/<%= p.getUnits() %></h6>
                                        <h6 class="category">Category : <%= p.getCategory() %></h6>

                                        <% 
                                            String benefits = p.getBenefits();
                                            if (benefits != null && !benefits.trim().isEmpty()) { 
                                        %>
                                            <button type="button" class="btn btn-sm btn-outline-primary mb-2" 
                                                    data-toggle="modal" 
                                                    data-target="#benefitsModal<%= p.getId() %>">
                                                <i class="fas fa-info-circle"></i> Benefits
                                            </button>

                                            <!-- Benefits Modal -->
                                            <div class="modal fade" id="benefitsModal<%= p.getId() %>" tabindex="-1" role="dialog">
                                                <div class="modal-dialog" role="document">
                                                    <div class="modal-content">
                                                        <div class="modal-header">
                                                            <h5 class="modal-title"><%= p.getName() %> – Benefits</h5>
                                                            <button type="button" class="close" data-dismiss="modal">&times;</button>
                                                        </div>
                                                        <div class="modal-body">
                                                            <%= benefits %>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        <% } %>

                                        <div class="mt-3 d-flex justify-content-between">
                                        <a href="AddToCartServlet?id=<%= p.getId() %>&type=agri" class="btn btn-dark">Add Cart</a>
                                            <a href="OrderNowServlet?quantity=1&id=<%=p.getId()%>" class="btn btn-success">Buy</a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                    <%  }
                    } else { %>
                        <div class="col-12 text-center">
                            <h4>No products found in this category.</h4>
                        </div>
                    <% } %>
                </div>
            </div>
        </div>
    </div>
    

    <%@include file="include/footer.jsp" %>
</body>
</html>