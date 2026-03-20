<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="cn.ecommerce.model.User" %>
<%
    // If user is already logged in, redirect to home
    User auth = (User) session.getAttribute("auth");
    if (auth != null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Farmkart</title>
    <!-- Bootstrap 4 CSS -->
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Poppins', sans-serif;
            background: url('images/farm-background.jpg') no-repeat center center fixed;
            background-size: cover;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        .register-card {
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(8px);
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
            padding: 40px;
            width: 100%;
            max-width: 450px;
            animation: fadeInUp 1s ease;
        }
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        .register-card h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #2c3e50;
            font-weight: 600;
        }
        .register-card .brand {
            text-align: center;
            margin-bottom: 20px;
        }
        .register-card .brand i {
            font-size: 60px;
            color: #28a745;
        }
        .form-group {
            position: relative;
            margin-bottom: 25px;
        }
        .form-group i {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #aaa;
            transition: color 0.3s;
            z-index: 1;
        }
        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 12px 20px 12px 45px;
            border: 1px solid #ddd;
            border-radius: 30px;
            outline: none;
            transition: all 0.3s;
            font-size: 16px;
            background: white;
        }
        .form-group textarea {
            resize: vertical;
            min-height: 80px;
            padding-top: 12px;
        }
        .form-group input:focus,
        .form-group textarea:focus {
            border-color: #28a745;
            box-shadow: 0 0 8px rgba(40, 167, 69, 0.3);
        }
        .form-group input:focus + i,
        .form-group textarea:focus + i {
            color: #28a745;
        }
        .btn-register {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 30px;
            background: linear-gradient(135deg, #28a745, #218838);
            color: white;
            font-size: 18px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            margin-top: 10px;
        }
        .btn-register:hover {
            background: linear-gradient(135deg, #218838, #1e7e34);
            transform: scale(1.02);
            box-shadow: 0 5px 15px rgba(40, 167, 69, 0.4);
        }
        .login-link {
            text-align: center;
            margin-top: 20px;
            color: #555;
        }
        .login-link a {
            color: #28a745;
            font-weight: 600;
            text-decoration: none;
        }
        .login-link a:hover {
            text-decoration: underline;
        }
        hr {
            border-top: 1px solid #ddd;
        }
        .terms {
            text-align: center;
            font-size: 13px;
            color: #777;
            margin-top: 15px;
        }
        .terms a {
            color: #28a745;
            text-decoration: none;
        }
        .terms a:hover {
            text-decoration: underline;
        }
        /* Responsive */
        @media (max-width: 576px) {
            .register-card {
                padding: 30px 20px;
            }
        }
    </style>
</head>
<body>
    <div class="register-card">
        <div class="brand">
            <i class="fas fa-seedling"></i>
        </div>
        <h2>Join Farmkart Family</h2>
        <form action="user-register" method="post">
            <!-- Name -->
            <div class="form-group">
                <i class="fas fa-user"></i>
                <input type="text" name="login-name" placeholder="Full Name" required>
            </div>
            <!-- Email -->
            <div class="form-group">
                <i class="fas fa-envelope"></i>
                <input type="email" name="login-email" placeholder="Email Address" required>
            </div>
            <!-- Password -->
            <div class="form-group">
                <i class="fas fa-lock"></i>
                <input type="password" name="login-password" placeholder="Password" required>
            </div>
            <!-- Confirm Password (optional but recommended) -->
            <div class="form-group">
                <i class="fas fa-lock"></i>
                <input type="password" name="confirm-password" placeholder="Confirm Password" required>
            </div>
            <!-- Address -->
            <div class="form-group">
                <i class="fas fa-map-marker-alt"></i>
                <textarea name="login-address" placeholder="Address" required></textarea>
            </div>
            <!-- Optional: Terms and conditions -->
            <div class="form-check mb-3">
                <input type="checkbox" class="form-check-input" id="terms" required>
                <label class="form-check-label" for="terms">I agree to the <a href="terms.jsp">Terms & Conditions</a></label>
            </div>
            <button type="submit" class="btn-register">Create Account</button>
            <hr>
            <div class="login-link">
                Already have an account? <a href="login.jsp">Login here</a>
            </div>
            <div class="terms">
                By registering, you agree to our <a href="privacy.jsp">Privacy Policy</a>.
            </div>
        </form>
    </div>

    <!-- Optional: Add simple password match validation (client-side) -->
    <script>
        document.querySelector('form').addEventListener('submit', function(e) {
            var password = document.querySelector('input[name="login-password"]').value;
            var confirm = document.querySelector('input[name="confirm-password"]').value;
            if (password !== confirm) {
                e.preventDefault();
                alert('Passwords do not match!');
            }
        });
    </script>

    <!-- Bootstrap JS (optional, not strictly needed for functionality) -->
    <script src="https://code.jquery.com/jquery-3.2.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.12.9/dist/umd/popper.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js"></script>
</body>
</html>	