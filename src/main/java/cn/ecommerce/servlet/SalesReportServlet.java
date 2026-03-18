package cn.ecommerce.servlet;

import cn.ecommerce.dao.OrderDao;
import cn.ecommerce.model.Order;
import cn.ecommerce.model.User;
import com.lowagie.text.*;
import com.lowagie.text.pdf.PdfWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/SalesReportServlet")
public class SalesReportServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            User auth = (User) request.getSession().getAttribute("auth");
            if (auth == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            OrderDao orderDao = new OrderDao();
            List<Order> orders = orderDao.userOrders(auth.getId());

            if (orders == null || orders.isEmpty()) {
                response.getWriter().write("No orders found.");
                return;
            }

            response.setContentType("application/pdf");
            response.setHeader("Content-Disposition", "attachment; filename=\"payment_receipt.pdf\"");

            Document document = new Document(PageSize.A4);
            PdfWriter.getInstance(document, response.getOutputStream());
            document.open();

            Font titleFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 18);
            Paragraph title = new Paragraph("Payment Receipt", titleFont);
            title.setAlignment(Element.ALIGN_CENTER);
            document.add(title);

            document.add(new Paragraph(" "));
            document.add(new Paragraph("Customer: " + auth.getName()));
            document.add(new Paragraph("Email: " + auth.getEmail()));
            document.add(new Paragraph(" "));

            Table table = new Table(4);
            table.setWidth(100);
            table.setPadding(5);

            table.addCell("Order ID");
            table.addCell("Product");
            table.addCell("Quantity");
            table.addCell("Price (Rs)");

            double totalAmount = 0;
            for (Order o : orders) {
                table.addCell(String.valueOf(o.getOrderId()));
                table.addCell(o.getName());
                table.addCell(String.valueOf(o.getQuantity()));
                table.addCell(String.valueOf(o.getPrice()));
                totalAmount += o.getPrice();
            }
            document.add(table);

            document.add(new Paragraph(" "));
            Paragraph totalPara = new Paragraph("Total Amount: Rs " + totalAmount,
                    FontFactory.getFont(FontFactory.HELVETICA_BOLD, 12));
            totalPara.setAlignment(Element.ALIGN_RIGHT);
            document.add(totalPara);

            document.add(new Paragraph(" "));
            document.add(new Paragraph("Thank you for shopping with Farmkart!"));

            document.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("Error generating PDF: " + e.getMessage());
        }
    }
}