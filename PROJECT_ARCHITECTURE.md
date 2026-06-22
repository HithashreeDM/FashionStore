# Fashion Store: Frontend Development & Architecture

This document provides an overview of the frontend technologies used in the Fashion Store e-commerce application and explains the underlying MVC (Model-View-Controller) architecture.

## 1. Frontend Technology Stack

The user interface of this application is built using standard web technologies:

*   **HTML5 (Structure)**: Used via JavaServer Pages (JSP) to define the skeleton of the web pages. Semantic elements like `<header>`, `<footer>`, `<section>`, and `<nav>` are used for better SEO and accessibility.
*   **CSS3 (Styling)**: A custom `style.css` file manages the visual aesthetics. 
    *   **Layout**: Uses Flexbox and CSS Grid for responsive design.
    *   **Branding**: Features "Aurora Text" effects (linear gradients with animations) on the title and hero sections for a premium look.
    *   **Components**: Clean, modern product cards with hover effects and smooth transitions.
*   **JavaScript (Interactivity)**: Vanilla JavaScript in `main.js` handles client-side logic:
    *   **Quick View**: Dynamically opens a modal to show product details without a page reload.
    *   **Lazy Loading**: Uses `IntersectionObserver` to load images only when they enter the viewport, improving performance.
    *   **Form Validation**: Validates user inputs for login and registration before sending data to the server.

---

## 2. Project Architecture (MVC)

The application follows the **Model-View-Controller (MVC)** design pattern, which separates the application into three main logical components:

```mermaid
graph TD
    User((User/Browser)) -->|Request| Controller[Controller: Servlets]
    Controller -->|Fetch Data| Model[Model: DAOs & Entities]
    Model -->|Database Query| DB[(MySQL Database)]
    DB -->|Return Data| Model
    Model -->|Java Objects| Controller
    Controller -->|Forward Data| View[View: JSPs]
    View -->|HTML/CSS/JS| User
```

*   **Model**: Represents the data and business logic. This includes the Java classes (Entities like `Product`, `User`) and the Data Access Objects (DAOs) that interact with the MySQL database via JDBC.
*   **View**: The presentation layer. This consists of the JSP files located in `WEB-INF/views`. They take the data provided by the Controller and render it into HTML for the browser.
*   **Controller**: The brain of the application. These are Java Servlets (like `ProductServlet`, `CartServlet`) that handle incoming HTTP requests, process logic, interact with the Model, and decide which View to display.

---

## 3. Project Directory Structure

```text
Fashion_Store/
├── src/main/java/                # Backend Java Logic
│   └── com.fashionstore.
│       ├── controller/           # Servlets (Controllers)
│       ├── dao/                  # JDBC Logic (Model)
│       ├── model/                # Data Objects (Model)
│       └── util/                 # DB Connection
├── src/main/resources/           # Configuration
│   └── database.sql              # Database Schema
└── src/main/webapp/              # Frontend Files
    ├── WEB-INF/views/            # JSPs (Views)
    │   └── partials/             # Reusable UI (Header/Footer)
    └── assets/                   # Static Assets
        ├── css/                  # Custom Styles
        ├── js/                   # Frontend Logic
        └── images/               # Product Imagery (Men/Women/Kids)
```

---

## 4. Backend Development Stack

The backend of the Fashion Store is a robust Java-based system built for scalability and performance. Here are the core technologies used:

### Java (The Core Language)
- **Version**: JDK 21
- **Role**: Used for all business logic, data processing, and server-side operations. Java provides the strongly-typed foundation for the entire application.

### Jakarta Servlets (The Controller)
- **Role**: Servlets (like `ProductServlet`, `CartServlet`) act as the entry point for every request.
- **Functionality**: They receive data from the user (via HTML forms or URLs), process it, and determine which JSP page should be shown next. They manage the flow of the application.

### JDBC (The Data Bridge)
- **Technology**: Java Database Connectivity (JDBC).
- **Role**: It is the API that allows the Java application to talk to the MySQL database.
- **Pattern**: We use **PreparedStatements** throughout the project to ensure security against SQL Injection attacks and to optimize database performance.

### MySQL (The Data Store)
- **Role**: A relational database that stores all persistent information:
    - **Users**: Credentials, profiles, and addresses.
    - **Products**: Descriptions, pricing, and category mappings.
    - **Orders & Cart**: Real-time shopping data and transaction history.

### Maven (Project Management)
- **Role**: Manages all dependencies (like the MySQL Driver and Jakarta Servlet API) and handles the build process (`clean`, `package`, `run`). It ensures the project environment is consistent and reproducible.

---

## 5. Key Backend Components

1.  **DAOs (Data Access Objects)**: Specialized classes that contain all the SQL queries. They abstract the database complexity away from the rest of the app.
2.  **Models (Entities)**: Simple Java classes (POJOs) that represent our data (e.g., a `Product` class with `id`, `name`, `price`).
3.  **DBConnection Utility**: A central class that manages the database connection pool, ensuring efficient resource usage.
4.  **Security**: Implements server-side validation and session management to keep user data safe.

