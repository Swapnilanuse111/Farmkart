package cn.ecommerce.servlet;

import cn.ecommerce.dao.AgriProductDao;
import cn.ecommerce.dao.ProductDao;
import cn.ecommerce.model.AgriProduct;
import cn.ecommerce.model.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.Arrays;
import java.util.List;
import java.util.Scanner;

@WebServlet("/SellServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2,
    maxFileSize = 1024 * 1024 * 10,
    maxRequestSize = 1024 * 1024 * 50
)
public class SellServlet extends HttpServlet {
    private static final String UPLOAD_DIR = "images";

    private static final List<String> AGRI_CATEGORIES = Arrays.asList(
        "Vegetable Seeds", "Fruit Seeds", "Flower Seeds",
        "Exotic & Herbs", "Home Garden Seeds", "Forest Seeds"
    );

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String name = getValue(request.getPart("name"));
            String category = getValue(request.getPart("category"));
            String priceStr = getValue(request.getPart("price"));
            String units = getValue(request.getPart("units"));
            String benefits = getValue(request.getPart("benefits"));

            if (name == null || category == null || priceStr == null || units == null) {
                response.sendRedirect("sell.jsp?error=Missing fields");
                return;
            }

            double price = Double.parseDouble(priceStr);

            Part filePart = request.getPart("image");
            if (filePart == null || filePart.getSize() == 0) {
                response.sendRedirect("sell.jsp?error=Image required");
                return;
            }
            String fileName = filePart.getSubmittedFileName();
            if (fileName == null || fileName.isEmpty()) {
                response.sendRedirect("sell.jsp?error=Invalid image file");
                return;
            }

            String uploadPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIR;
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();
            filePart.write(uploadPath + File.separator + fileName);

            boolean isAdded = false;

            if (AGRI_CATEGORIES.contains(category)) {
                AgriProduct agriProduct = new AgriProduct();
                agriProduct.setName(name);
                agriProduct.setCategory(category);
                agriProduct.setPrice(price);
                agriProduct.setUnits(units);
                agriProduct.setImage(fileName);
                agriProduct.setBenefits(benefits);

                AgriProductDao agriDao = new AgriProductDao();
                isAdded = agriDao.addAgriProduct(agriProduct);
            } else {
                Product product = new Product();
                product.setName(name);
                product.setCategory(category);
                product.setPrice(price);
                product.setUnits(units);
                product.setImage(fileName);
                product.setBenefits(benefits);

                ProductDao productDao = new ProductDao();
                isAdded = productDao.addProduct(product);
            }

            if (isAdded) {
                response.sendRedirect("sell-dashboard.jsp?success=Product added successfully");
            } else {
                response.sendRedirect("sell.jsp?error=Failed to add product");
            }
        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect("sell.jsp?error=Invalid price format");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("sell.jsp?error=" + e.getMessage());
        }
    }

    private String getValue(Part part) throws IOException {
        if (part == null) return null;
        try (Scanner scanner = new Scanner(part.getInputStream(), StandardCharsets.UTF_8.name())) {
            return scanner.hasNext() ? scanner.nextLine() : null;
        }
    }
}