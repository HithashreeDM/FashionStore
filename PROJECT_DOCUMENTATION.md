# 👗 Fashion Store - Project Documentation

## 1. Project Overview
The Fashion Store is a full-stack e-commerce web application designed with a premium, modern aesthetic. It allows users to browse collections for Men, Women, and Kids, manage a shopping cart, and perform secure checkouts.

---

## 2. Technology Stack
*   **Frontend**: JSP (JavaServer Pages), CSS3 (Flexbox & Grid), JavaScript.
*   **Backend**: Java Servlets (Controller Layer), JDBC (Data Access).
*   **Database**: MySQL 8.0+.
*   **Build Tool**: Apache Maven.
*   **Server**: Apache Tomcat 10.1+.

---

## 3. Architecture (MVC)
The project follows the **Model-View-Controller** pattern:
*   **Model**: POJO classes (`Product`, `User`, `Cart`) representing the data.
*   **View**: JSP pages that render the HTML and handle the user interface.
*   **Controller**: Servlets that handle HTTP requests, talk to the database via DAOs, and forward users to the correct pages.

---

## 4. Key Features
*   **Category-Based Navigation**: Home page with "Explore" buttons for targeted shopping.
*   **Product Management**: 3 specific items per category with matching high-quality images.
*   **User Authentication**: Secure Login, Registration, and Session management.
*   **Shopping Cart**: Full CRUD functionality for cart items, including size selection.
*   **Responsive UI**: Mobile-friendly navigation and a professional 3-column footer.

---

## 5. Database Schema
*   **categories**: Stores 'men', 'women', and 'kids'.
*   **products**: Contains names, descriptions, prices, and long Unsplash/Pexels image URLs.
*   **product_variants**: Manages stock levels for different sizes (S, M, L).
*   **users**: Secure storage for customer profiles and addresses.
*   **cart/cart_items**: Temporary storage for shopping sessions.
*   **orders/order_items**: Persistent storage for finalized purchases.

---

## 6. How the Frontend Connects to the Backend
1.  **Request**: User clicks a link in the **JSP**.
2.  **Process**: The **Servlet** receives the request and calls the **DAO**.
3.  **Data**: The **DAO** retrieves data from **MySQL** and returns it as Java objects.
4.  **Response**: The **Servlet** passes the objects to the **JSP**, which displays the final page.

---

## 7. Setup & Run Instructions
1.  **Database**: Execute the `src/main/resources/database.sql` script in MySQL Workbench.
2.  **Build**: Run `mvn clean install` to compile the project.
3.  **Run**: Run `cargo:run` to start the Tomcat server.
4.  **Access**: Open `http://localhost:8080/FashionStore/` in your browser.

---
© 2026 Fashion Store Project
