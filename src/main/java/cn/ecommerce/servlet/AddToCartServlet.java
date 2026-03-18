package cn.ecommerce.servlet;

import cn.ecommerce.dao.AgriProductDao;
import cn.ecommerce.dao.ProductDao;
import cn.ecommerce.model.Cart;
import cn.ecommerce.model.Product;
import cn.ecommerce.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;

@WebServlet("/AddToCartServlet")
public class AddToCartServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            User auth = (User) request.getSession().getAttribute("auth");
            if (auth == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            int id = Integer.parseInt(request.getParameter("id"));
            String type = request.getParameter("type");
            if (type == null) type = "regular";

            Product product = null;
            if ("agri".equals(type)) {
                AgriProductDao agriDao = new AgriProductDao();
                product = agriDao.getSingleAgriProduct(id);
            } else {
                ProductDao prodDao = new ProductDao();
                product = prodDao.getSingleProduct(id);
            }

            if (product == null) {
                out.println("<h3>Product not found!</h3>");
                return;
            }

            Cart cartItem = new Cart();
            cartItem.setId(product.getId());
            cartItem.setName(product.getName());
            cartItem.setCategory(product.getCategory());
            cartItem.setPrice(product.getPrice());
            cartItem.setQuantity(1);

            HttpSession session = request.getSession();
            ArrayList<Cart> cartList = (ArrayList<Cart>) session.getAttribute("cart-list");
            if (cartList == null) {
                cartList = new ArrayList<>();
                cartList.add(cartItem);
                session.setAttribute("cart-list", cartList);
                response.sendRedirect("index.jsp");
            } else {
                boolean exists = false;
                for (Cart c : cartList) {
                    if (c.getId() == id) {
                        exists = true;
                        out.println("<h3 style='color:crimson; text-align: center'>Item Already in Cart. <a href='cart.jsp'>GO to Cart Page</a></h3>");
                        break;
                    }
                }
                if (!exists) {
                    cartList.add(cartItem);
                    response.sendRedirect("index.jsp");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}