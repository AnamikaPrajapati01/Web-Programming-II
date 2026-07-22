# SheWear — Fashion E-commerce Platform

A Java-based e-commerce web application built with **Spring MVC**, featuring user authentication, a product catalog, a session-based shopping cart, and an admin dashboard. Originally scaffolded as a Spring MVC "Hello World" project, it has grown into a small full-featured store on the `week7` branch.

## Features

- 🔐 **User authentication**
  - Signup / login / logout with session-based auth for the JSP frontend
  - Passwords hashed with **Spring Security Crypto (BCrypt)**
  - A separate **JWT REST login endpoint** (`/api/auth/login`) for API-based auth
- 🛍️ **Product catalog** — Browse products on the home page; admins can add or delete products (name, description, price, image URL)
- 🛒 **Shopping cart** — Session-based cart: add items, view subtotal/total, remove individual items, or clear the whole cart
- 🛠️ **Admin panel** — Manage users and products from a dedicated dashboard (`/admin`)
- 🗄️ **Data layer** — Clean DAO → Service → Controller architecture with DTOs, backed by an embedded **H2 database**
- 🧪 **Testing**
  - JUnit 5 for unit tests
  - Cucumber (BDD) feature files for form validation scenarios
  - Gatling for load/performance testing
- 📦 Packaged as a **WAR** and deployed to **Apache Tomcat 10**

## Tech Stack

| Layer | Technology |
|---|---|
| Framework | Spring MVC 6.2 |
| Language | Java 17 |
| Views | JSP + JSTL |
| Security | Spring Security Crypto (BCrypt), JWT (jjwt) |
| Database | H2 (embedded), Spring JDBC |
| Logging | SLF4J + Logback |
| Build tool | Maven |
| Server | Apache Tomcat 10.1 |
| Testing | JUnit 5, Cucumber, Gatling |

## Project Structure

```
shewear-fashion-platform-ecommerce/
├── src/
│   ├── main/
│   │   ├── java/com/example/
│   │   │   ├── controller/     # HomeController, LoginController, AuthController (JWT),
│   │   │   │                   # ProductController, CartController, AdminController,
│   │   │   │                   # LogoutController, EmployeeController, HelloController
│   │   │   ├── model/           # User, Product, CartItem, Register, Employee
│   │   │   ├── dto/             # UserDTO, ProductDTO, EmployeeDTO
│   │   │   ├── dao/             # DAO interfaces + implementations
│   │   │   ├── service/         # UserService, ProductService, EmployeeService
│   │   │   ├── security/        # JwtUtil, JwtAuthInterceptor, SessionAuthInterceptor
│   │   │   └── resources/       # logback.xml
│   │   └── webapp/
│   │       ├── WEB-INF/
│   │       │   ├── views/       # Login.jsp, signup.jsp, index.jsp, cart.jsp,
│   │       │   │                # adminPanel.jsp, hello.jsp, etc.
│   │       │   ├── web.xml
│   │       │   └── dispatcher-servlet.xml
│   │       └── css/style.css
│   └── test/
│       ├── java/com/example/
│       │   ├── model/           # EmployeeValidationTest (JUnit)
│       │   ├── cucumber/         # Step definitions + test runner
│       │   └── gatling/          # Load test simulation
│       └── resources/features/   # employee_form.feature (Cucumber scenarios)
├── data/                         # H2 database file (employeedb.mv.db)
├── pom.xml
├── run.sh / run.bat              # One-command build + deploy + run scripts
├── SETUP_GUIDE.md                # Detailed setup instructions (Windows/macOS)
└── Spring_MVC_Guide.md           # Spring MVC concepts reference
```

## Getting Started

### Prerequisites

- **Java 17+** ([Eclipse Temurin](https://adoptium.net/) recommended)
- **Apache Maven**
- Internet access on first run (Maven downloads dependencies; the run scripts also download Tomcat if it isn't present)

### Quick Start (recommended)

The repo includes scripts that build the project, download Tomcat if needed, deploy the WAR, and start the server — all in one command.

**macOS / Linux:**
```bash
chmod +x run.sh
./run.sh
```

**Windows:**
```cmd
run.bat
```

Once running, open:
```
http://localhost:8080/SpringMvcHelloWorld/home
```

Stop the server:
```bash
./run.sh stop      # macOS/Linux
run.bat stop        # Windows
```

Rebuild and restart:
```bash
./run.sh restart    # macOS/Linux
run.bat restart      # Windows
```

### Manual Setup

1. **Build the project:**
   ```bash
   mvn clean package
   ```
   This produces `target/SpringMvcHelloWorld.war`.

2. **Deploy to Tomcat:** Copy the WAR file into your Tomcat 10 `webapps/` folder.

3. **Start Tomcat**, then visit:
   ```
   http://localhost:8080/SpringMvcHelloWorld/home
   ```

See `SETUP_GUIDE.md` for detailed platform-specific instructions and troubleshooting.

## Key Routes

| Method | Route | Description |
|---|---|---|
| GET | `/home` | Home page — lists products, shows logged-in user if any |
| GET/POST | `/login` | Login form and submission (session-based auth) |
| POST | `/api/auth/login` | JWT-based REST login (`{ "email", "password" }` → token) |
| GET | `/signup` (approx.) | User registration |
| GET | `/logout` | Log out and invalidate session |
| POST | `/products/add` | Add a product (admin only) |
| POST | `/products/delete` | Delete a product (admin only) |
| POST | `/cart/add` | Add a product to the session cart |
| GET | `/cart` | View cart contents and total |
| POST | `/cart/remove` | Remove one item from the cart |
| POST | `/cart/clear` | Empty the cart |
| GET | `/admin` | Admin dashboard (users + products) |
| POST | `/admin/users/delete` | Delete a user (admin only) |

> Route paths are inferred from the controllers' `@RequestMapping`/`@GetMapping`/`@PostMapping` annotations — check the controller classes for exact parameters.

## Testing

- **Unit tests:** `mvn test` runs JUnit 5 tests (e.g. `EmployeeValidationTest`)
- **BDD tests:** Cucumber scenarios live in `src/test/resources/features/employee_form.feature`, with step definitions in `src/test/java/com/example/cucumber/`
- **Load testing:** A Gatling simulation (`EmployeeFormSimulation`) is included for performance testing

## Notes

- The project still carries some `Employee`-related code (DAO, service, controller, Cucumber/Gatling tests) from an earlier iteration of the assignment — these coexist with the e-commerce features and aren't part of the core shopping flow.
- The root `README.md` in this branch may still describe the original "Spring MVC Hello World" scaffold; this document reflects the current state of the `week7` branch.
