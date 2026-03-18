package cn.ecommerce.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import cn.ecommerce.dao.PaymentDao;
import cn.ecommerce.model.Payment;

@WebServlet("/PaymentServlet")
public class PaymentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int userId = Integer.parseInt(request.getParameter("userId"));
            double amount = Double.parseDouble(request.getParameter("amount"));
            String paymentMethod = request.getParameter("paymentMethod");
            String billingAddress = request.getParameter("billingAddress");

            Payment payment = new Payment(userId, amount, paymentMethod, billingAddress);

            PaymentDao paymentDao = new PaymentDao();
            boolean success = paymentDao.processPayment(payment);

            if (success) {
                response.sendRedirect("order-success.jsp");
            } else {
                response.sendRedirect("payment-failure.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("payment-failure.jsp");
        }
    }
}