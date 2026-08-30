<div align="center">

<img src="https://img.icons8.com/color/96/leaf.png" width="70" alt="Farmkart logo"/>

# 🌱 Farmkart

**A farmer-to-customer e-commerce platform for seeds, produce & farming essentials.**

[![Java](https://img.shields.io/badge/Java-JDK%208+-orange?style=flat-square&logo=openjdk)](https://www.oracle.com/java/)
[![JSP](https://img.shields.io/badge/JSP-Servlets-red?style=flat-square&logo=apache-tomcat)](https://tomcat.apache.org/)
[![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=flat-square&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Bootstrap](https://img.shields.io/badge/Bootstrap-4-7952B3?style=flat-square&logo=bootstrap&logoColor=white)](https://getbootstrap.com/)
[![License](https://img.shields.io/badge/License-MIT-green?style=flat-square)](#license)

[Features](#-features) •
[Tech Stack](#-tech-stack) •
[Screenshots](#-screenshots) •
[Getting Started](#-getting-started) •
[Project Structure](#-project-structure) •
[Roadmap](#-roadmap)

</div>

---

## 📖 About

**Farmkart** connects farmers directly with customers — cutting out the middleman
that typically eats into a farmer's margins. Farmers can list seeds, produce, and
farming essentials for sale, while customers browse by category, search, and
order with a smooth, modern shopping experience.

Built as a full-stack Java web application using JSP/Servlets on the backend and
a custom-designed, responsive Bootstrap frontend.

## ✨ Features

- 🔐 **User authentication** — session-based login, registration & logout
- 🛒 **Shopping cart** — add, remove, and adjust quantities in real time with instant toast feedback
- 🌾 **8 product categories** — Vegetable Seeds, Fruit Seeds, Flower Seeds, Exotic & Herbs, Home Garden Seeds, Forest Seeds, Pesticides/Fertilizers, and Accessories
- 🔍 **Product search** — keyword + category filtering
- 💰 **Sell as a farmer** — any logged-in user can list their own products for sale, complete with image upload and live preview
- 📦 **Order management** — checkout flow and order history
- 👤 **User profiles** — dropdown with avatar initials, quick links to orders & listings
- 📱 **Fully responsive** — mobile-friendly navbar, product grid, and forms
- 🎨 **Custom UI** — hero banner, animated category cards, toast notifications, and a consistent green-accented design system throughout

## 🛠 Tech Stack

| Layer | Technology |
|---|---|
| **Backend** | Java, JSP, Servlets, JDBC |
| **Database** | MySQL |
| **Frontend** | HTML5, CSS3, JavaScript, Bootstrap 4, Font Awesome |
| **Server** | Apache Tomcat 9 |
| **Build/IDE** | Eclipse / Maven (Dynamic Web Project) |

## 📸 Screenshots

<div align="center">

### 🏠 Home Page
| | |
|---|---|
| ![Home](home1.png) |
|![Home](home2.png) |

### 🔐 Login
<img src="login.png" width="500" alt="Login page"/>

### 👤 Profile
<img src="profile.png" width="700" alt="Profile page"/>

### 🛒 Orders
| Current Orders | Order History |
|---|---|
| ![Orders](orders.png) | ![Old Orders](oldoders.png) |

### 💵 Sell &amp; Checkout
| Add a Product | Payment Options |
|---|---|
| ![Add Product](agreeproduct.png) | 
![Payment Options](PaymentOption.png) |

### 🤖 AI Assistant
<img src="AI%20Assistant.png" width="700" alt="AI Assistant feature"/>

</div>

## 🚀 Getting Started

### Prerequisites

- JDK 8 or higher
- Apache Tomcat 9
- MySQL 8.0
- Eclipse IDE (or any IDE with Dynamic Web Project / Maven support)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/Swapnilanuse111/Farmkart.git
   cd Farmkart
   ```

2. **Set up the database**
   ```sql
   CREATE DATABASE farmkart;
   USE farmkart;
   -- import the schema
   SOURCE database/farmkart_schema.sql;
   ```

3. **Configure the DB connection**

   Update your connection details in `src/main/java/cn/ecommerce/connection/DbCon.java`:
   ```java
   private static final String URL = "jdbc:mysql://localhost:3306/farmkart";
   private static final String USER = "root";
   private static final String PASSWORD = "your_password";
   ```

4. **Deploy to Tomcat**
   - Import the project into Eclipse as a Dynamic Web Project
   - Add the project to Tomcat 9's server
   - Run on server → visit `http://localhost:8080/Farmkart/index.jsp`

## 📁 Project Structure

```
Farmkart/
├── src/main/java/cn/ecommerce/
│   ├── model/          # User, Product, Cart entity classes
│   ├── dao/             # ProductDao, UserDao — database access layer
│   ├── connection/       # DbCon — JDBC connection handling
│   └── servlet/           # AddToCartServlet, OrderNowServlet, SellServlet, etc.
├── WebContent/  (or src/main/webapp/)
│   ├── include/
│   │   ├── nav.jsp        # Shared navigation bar
│   │   ├── header.jsp     # Common <head> includes (CSS/JS/Bootstrap)
│   │   └── footer.jsp     # Shared footer
│   ├── images/            # Product & UI images
│   ├── index.jsp          # Homepage — hero, categories, product grid
│   ├── cart.jsp            # Shopping cart
│   ├── sell.jsp             # List-a-product form
│   ├── login.jsp / register.jsp
│   ├── profile.jsp
│   └── order.jsp
└── database/
    └── farmkart_schema.sql
```

## 🗺 Roadmap

- [ ] Product ratings & reviews
- [ ] Order tracking with status updates
- [ ] Payment gateway integration
- [ ] Admin dashboard for managing all listings
- [ ] Email notifications on order/sell events
- [ ] Wishlist feature

## 🤝 Contributing

Contributions are welcome! Feel free to open an issue or submit a pull request.

1. Fork the repo
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

Distributed under the MIT License. See `LICENSE` for more information.

## 👤 Author

**Swapnil Anuse**
MCA — Shivaji University, Kolhapur

[![GitHub](https://img.shields.io/badge/GitHub-Swapnilanuse111-181717?style=flat-square&logo=github)](https://github.com/Swapnilanuse111)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-0A66C2?style=flat-square&logo=linkedin)](https://linkedin.com/in/swapnil-anuse-94016319)
[![Email](https://img.shields.io/badge/Email-Contact-D14836?style=flat-square&logo=gmail&logoColor=white)](mailto:swapnil.anuse111@gmail.com)

---

<div align="center">
<sub>If you found this project useful, consider giving it a ⭐ on GitHub!</sub>
</div>
