package cn.ecommerce.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import cn.ecommerce.dao.OrderDao;
import cn.ecommerce.model.Cart;
import cn.ecommerce.model.Order;
import cn.ecommerce.model.User;

@WebServlet("/OrderNowServlet")
public class OrderNowServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            SimpleDateFormat formatter = new SimpleDateFormat("yyyy-MM-dd");
            Date date = new Date();

            User auth = (User) request.getSession().getAttribute("auth");

            if (auth != null) {
                String productIdStr = request.getParameter("id");
                String quantityStr = request.getParameter("quantity");

                if (productIdStr == null || quantityStr == null) {
                    response.sendRedirect("error.jsp");
                    return;
                }

                int productId = Integer.parseInt(productIdStr.trim());
                int productQuantity = Integer.parseInt(quantityStr.trim());

                if (productQuantity <= 0) {
                    productQuantity = 1;
                }

                Order orderModel = new Order();
                orderModel.setId(productId);
                orderModel.setUid(auth.getId());
                orderModel.setQuantity(productQuantity);
                orderModel.setDate(formatter.format(date));

                OrderDao orderDao = new OrderDao();
                boolean result = orderDao.insertOrder(orderModel);

                if (result) {
                    ArrayList<Cart> cartList = (ArrayList<Cart>) request.getSession().getAttribute("cart-list");
                    if (cartList != null) {
                        cartList.removeIf(c -> c.getId() == productId);
                    }
                    response.sendRedirect("payment.jsp");
                } else {
                    out.println("Order failed");
                }
            } else {
                response.sendRedirect("login.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}