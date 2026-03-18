package cn.ecommerce.servlet;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import cn.ecommerce.dao.RegisterDao;
import cn.ecommerce.model.User;

@WebServlet("/user-register")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            String name = request.getParameter("login-name");
            String email = request.getParameter("login-email");
            String password = request.getParameter("login-password");
            String address = request.getParameter("login-address");

            RegisterDao rdao = new RegisterDao();
            User registeredUser = rdao.userRegister(name, email, password, address);

            if (registeredUser != null) {
                HttpSession oldSession = request.getSession(false);
                if (oldSession != null) {
                    oldSession.invalidate();
                }
                HttpSession newSession = request.getSession(true);
                newSession.setAttribute("auth", registeredUser);
                response.sendRedirect("index.jsp");
            } else {
                out.println("<h3 style='color:red'>Registration failed. Email may already be registered.</h3>");
                response.setHeader("Refresh", "2; URL=register.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}	