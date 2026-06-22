# 👗 Fashion Store: Full-Stack Project Master Guide

## 1. Project Introduction
**Fashion Store** is a high-end, modern e-commerce platform built with a focus on premium user experience and robust full-stack architecture. The project demonstrates the **MVC (Model-View-Controller)** pattern using Java Enterprise technologies and modern web design principles.

---

## 2. Frontend Development (UI/UX)
The frontend is designed to feel "alive" and interactive, drawing inspiration from luxury brands like Zara and Nike.

### Technologies Used:
*   **HTML5 & JSP**: Structural layer using JavaServer Pages for dynamic content rendering.
*   **CSS3 (Advanced)**: 
    *   **Aurora Design System**: Custom multi-color animated gradients for branding.
    *   **DiaTextReveal**: Animated text effects for the navbar logo.
    *   **Glassmorphism**: Backdrop blur effects on the Login (MagicCard) and QuickView components.
    *   **Responsive Layouts**: Utilizing CSS Grid and Flexbox for seamless mobile-to-desktop transitions.
*   **JavaScript (ES6+)**:
    *   **Theme Management**: Dark/Light mode toggle with `localStorage` persistence.
    *   **Dynamic Interactions**: Pointer-follow effects and real-time form validation.
    *   **Sorting Logic**: Triggering URL search parameters for live product reorganization.

---

## 3. Backend Development (Logic & API)
The backend is the engine of the application, handling all business logic, security, and data flow.

### Technologies Used:
*   **Java (JDK 21)**: The core programming language for the controller and model layers.
*   **Jakarta Servlets**: Acts as the Controller. It intercepts HTTP requests (GET/POST), processes data, and forwards users to specific JSP views.
*   **JDBC (Java Database Connectivity)**: The bridge between Java and MySQL, used for executing raw SQL queries and managing transactions.
*   **Apache Maven**: The project management and build tool, handling dependencies like MySQL Connector and JSTL.

### Security Features:
*   **Password Hashing**: Utilizing **SHA-256** hashing with UTF-8 encoding via the `PasswordUtil` class to ensure user data is never stored in plain text.
*   **Session Management**: Tracking logged-in users via the `HttpSession` object to protect private routes like the Cart and Profile pages.

---

## 4. Database Management (MySQL)
The database is structured to support high-performance lookups and relational integrity.

| Table Name | Description | Key Column | Relationship |
| :--- | :--- | :--- | :--- |
| **users** | Stores customer profiles and hashed passwords. | `id` (PK) | Parent of `orders` and `cart`. |
| **categories** | Defines product groups (Men, Women, Kids). | `id` (PK) | Parent of `products`. |
| **products** | Main catalog with names, prices, and image URLs. | `id` (PK) | Child of `categories`. |
| **product_variants** | Manages stock levels for sizes (S, M, L, XL). | `id` (PK) | Child of `products`. |
| **cart_items** | Temporary storage for user shopping sessions. | `id` (PK) | Link between `cart` and `variants`. |
| **orders** | Finalized transactions and shipping details. | `id` (PK) | Parent of `order_items`. |

---

## 5. Integration: How Everything Connects

### The Request-Response Cycle:
1.  **UI Layer**: A user clicks an "Explore" button or selects a **Price Sort** option.
2.  **Controller Layer**: The `ProductServlet` captures the request parameters (e.g., `?category=men&sort=lowToHigh`).
3.  **Data Access Layer**: The Servlet calls `ProductDao.getProductsByCategoryName(category, sort)`.
4.  **Database Layer**: JDBC executes a query with an `ORDER BY price ASC` clause.
5.  **Data Transfer**: The DB returns a `ResultSet`, which the DAO converts into a `List<Product>`.
6.  **Rendering**: The Servlet sets this list as a request attribute and forwards it to `products.jsp`, where **JSTL** loops through the data to display the cards.

### Code-Level Integration Example:
**1. Servlet (Controller)**
```java
// Fetching data and passing to view
UserDao userDao = new UserDao(DBConnection.getConnection());
User user = userDao.loginUser(email);
session.setAttribute("user", user);
```

**2. DAO (Data Access)**
```java
// JDBC query execution
try (PreparedStatement pt = this.con.prepareStatement(query)) {
    pt.setString(1, email);
    ResultSet rs = pt.executeQuery();
    // Mapping ResultSet to Model...
}
```

**3. JSP (View)**
```jsp
<!-- Displaying data using JSTL -->
<c:out value="${sessionScope.user.name}" />
```

---

## 6. Software Development Lifecycle (SDLC)

This project was developed following a **Modular/Iterative** approach:
1.  **Requirement Analysis**: Identifying core e-commerce needs (Cart, Auth, Categories).
2.  **Schema Design**: Creating a relational MySQL database to support variants and orders.
3.  **DAO Implementation**: Building the CRUD (Create, Read, Update, Delete) methods.
4.  **UI/UX Enhancement**: Layering modern CSS effects (Aurora, Dark Mode) on top of functional JSPs.
5.  **Testing & Optimization**: Fixing compilation errors and ensuring resource cleanup (Try-with-resources).

---

## 7. Setup Instructions
1.  **SQL Setup**: Import `src/main/resources/database.sql` into MySQL.
2.  **Configuration**: Update `DBConnection.java` with your local DB credentials.
3.  **Build**: Run `mvn clean package`.
4.  **Deploy**: Use the Cargo plugin or deploy the generated `.war` file to Apache Tomcat 10.1+.

---

## 8. Code Logic Walkthrough: How it Works

### A. Authentication Flow (Security)
1.  **Registration**: When a user submits the `register.jsp` form, the `RegisterServlet` captures the raw password. It uses `PasswordUtil.hashPassword()` to convert it into a **SHA-256 hash**. This hash is what gets stored in the MySQL `users` table.
2.  **Login**: The `LoginServlet` fetches the user record by email. It then takes the login password provided by the user, hashes it using the same SHA-256 algorithm, and compares it to the stored hash. If they match, the `User` object is stored in the `HttpSession`, granting access to private areas.

### B. Shopping Cart Management
*   **Adding Items**: When "Add to Cart" is clicked, the `AddToCartServlet` checks if the user is logged in. It then identifies the specific `product_variant` (product + size) and either creates a new record in `cart_items` or increments the quantity of an existing one.
*   **Real-time Totals**: The `CartServlet` calculates the total amount by joining the `cart_items`, `product_variants`, and `products` tables, ensuring the user always sees the most accurate price including size-based variations.

### C. Dynamic Product Sorting
The sorting feature works via **URL Parameters**:
1.  The user selects a sorting option (e.g., "Price: Low to High").
2.  The browser reloads with a query string: `?category=men&sort=lowToHigh`.
3.  The `ProductServlet` reads the `sort` parameter and passes it to the `ProductDao`.
4.  The DAO modifies the SQL query dynamically:
    *   `null` -> `ORDER BY id DESC` (Default)
    *   `lowToHigh` -> `ORDER BY price ASC`
    *   `highToHigh` -> `ORDER BY price DESC`

### D. Dark Mode Persistence
The theme switcher uses a "Double-Layer" approach:
1.  **Immediate Apply**: A small script in the `<head>` of the page checks `localStorage.getItem('theme')` before the body renders. This prevents the "white flash" when a user prefers dark mode.
2.  **Toggle Logic**: When the button is clicked, JavaScript toggles the `data-theme` attribute on the `<html>` element. CSS variables (e.g., `--background-color`) then automatically update their values based on the active theme.

### E. Resource Management (Stability)
All database operations use **Try-with-Resources**. This is a modern Java feature that automatically closes the `Connection`, `PreparedStatement`, and `ResultSet` even if an error occurs. This prevents the application from crashing due to "Too many open connections" during high traffic.

---

## 9. Project Directory Structure (Full)

Below is the complete architectural layout of the **Fashion Store** project, showing how files are organized by responsibility:

```text
Fashion_Store/
├── src/main/java/com/fashionstore/
│   ├── controller/             # Layer 1: Request Handlers (Controllers)
│   │   ├── LoginServlet.java        - Handles user authentication
│   │   ├── RegisterServlet.java     - Handles new user account creation
│   │   ├── HomeServlet.java         - Manages homepage category display
│   │   ├── ProductServlet.java      - Manages product listing & sorting
│   │   ├── CartServlet.java         - Displays the user's shopping cart
│   │   ├── AddToCartServlet.java    - Logic for adding items to cart
│   │   ├── CheckoutServlet.java     - Handles shipping & payment entry
│   │   └── PlaceOrderServlet.java   - Finalizes transaction in DB
│   ├── dao/                    # Layer 2: Data Access Objects (Model)
│   │   ├── UserDao.java             - SQL logic for user profiles
│   │   ├── ProductDao.java          - SQL logic for catalog & sorting
│   │   ├── CartDao.java             - SQL logic for session carts
│   │   └── OrderDao.java            - SQL logic for sales & history
│   ├── model/                  # Layer 3: Data Entities (POJOs)
│   │   ├── User.java                - User object mapping
│   │   ├── Product.java             - Product object mapping
│   │   ├── Cart.java                - Cart object mapping
│   │   └── Order.java               - Order object mapping
│   └── util/                   # Layer 4: System Utilities
│       ├── DBConnection.java        - MySQL Connection Management
│       └── PasswordUtil.java        - SHA-256 Hashing Logic
├── src/main/resources/
│   └── database.sql            # MySQL Schema & Initial Data
├── src/main/webapp/
│   ├── WEB-INF/views/          # Presentation Layer (Views)
│   │   ├── home.jsp                 - Store front / Categories
│   │   ├── products.jsp             - Product listing & filters
│   │   ├── login.jsp                - Auth page with MagicCard UI
│   │   ├── cart.jsp                 - Shopping cart overview
│   │   └── partials/                # Reusable Layout Components
│   │       ├── header.jsp           - Navbar, Logo, & Theme Toggler
│   │       └── footer.jsp           - Brand identity & Aurora text
│   └── assets/                 # Static Resources
│       ├── css/style.css            - Global Design System & Animations
│       ├── js/main.js               - Client-side interactivity
│       └── images/                  # Structured product photography
└── pom.xml                     # Maven Dependencies & Build Config
```

---
© 2026 Fashion Store Project - Engineered for Modern Retail.


