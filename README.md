# Online Shopping Platform

A JavaServer Pages (JSP) based online shopping web application backed by MySQL. The project provides customer shopping workflows and an admin area for managing products and orders.

<p align="center">
  <img src="https://img.shields.io/badge/Java-25-orange?logo=openjdk" alt="Java 25">
  <img src="https://img.shields.io/badge/JSP-JavaServer%20Pages-blue" alt="JSP">
  <img src="https://img.shields.io/badge/Database-MySQL-4479A1?logo=mysql&logoColor=white" alt="MySQL">
  <img src="https://img.shields.io/badge/Runtime-Apache%20Tomcat%2011-F8DC75?logo=apachetomcat&logoColor=black" alt="Apache Tomcat 11">
  <img src="https://img.shields.io/badge/IDE-Eclipse-2C2255?logo=eclipseide&logoColor=white" alt="Eclipse">
</p>

## Overview

Online Shopping Platform is a server-rendered web application built with JSP and Java. It connects to a MySQL database through JDBC and includes customer-facing shopping pages as well as a separate admin interface.

The application source is in the Eclipse web project at [Shopping_Platform](Shopping_Platform/).

## Features

### Customer
- Account registration and sign-in.
- Browse active products and search the catalogue.
- Add products to the cart, change quantities, and remove items.
- Provide delivery address and payment details during checkout.
- View an order bill and print it.
- Review order history and delivery status.
- Update account details, mobile number, password, and security question.
- Recover an account using the configured recovery details.
- Send a message to the administrator.

### Administration
- Admin sign-in and dashboard.
- Add products and edit product details.
- Activate or deactivate products.
- View received orders.
- Update order status to delivered or cancel an order.
- Review customer messages.

> Feature descriptions are based on the JSP pages and database operations present in the repository. Payment handling records a payment method and transaction ID supplied by the application; no payment gateway integration is evident in the current source.

## Technology Stack

| Area | Technology |
|---|---|
| Language | Java (Eclipse project currently targets JavaSE-25) |
| Server-side pages | JavaServer Pages (JSP) |
| Database access | JDBC |
| Database | MySQL |
| JDBC driver | MySQL Connector/J 8.0.31 (included under `WEB-INF/lib`) |
| Web container | Apache Tomcat (project runtime configured for Tomcat 11) |
| Frontend | HTML, CSS, JSP |
| IDE/project metadata | Eclipse |

This repository currently uses JSP pages with embedded Java/JDBC code. It does **not** contain a separate Servlet-based MVC controller layer or a Maven/Gradle build file.

## Repository Layout

```text
Online-Shopping-Project/
├── README.md
├── LICENSE
├── CONTRIBUTING.md
├── CHANGELOG.md
├── SECURITY.md
├── .gitignore
├── docs/
│   ├── ARCHITECTURE.md
│   ├── SETUP.md
│   ├── DATABASE.md
│   └── database/
│       └── schema.sql
└── Shopping_Platform/
    ├── .classpath
    ├── .project
    └── src/
        └── main/
            ├── java/project/
            │   └── ConnectionProvider.java
            └── webapp/
                ├── WEB-INF/
                │   ├── lib/
                │   └── web.xml
                ├── admin/
                ├── css/
                └── *.jsp
```

## Getting Started

### Prerequisites

Install the following before running the project:

- JDK 25 (or a compatible JDK configured in the Eclipse project).
- Eclipse IDE for Enterprise Java and Web Developers.
- Apache Tomcat 11.
- MySQL Server 8.x and a MySQL client such as MySQL Workbench.
- Git.

### 1. Clone the repository

```bash
git clone https://github.com/Rupam-07-sys/Online-Shopping-Project.git
cd Online-Shopping-Project
```

### 2. Create the database

Run the SQL script in [docs/database/schema.sql](docs/database/schema.sql). It creates the `OnlineShopping` database and the tables used by the application.

See [Database Guide](docs/DATABASE.md) for details.

### 3. Configure the database connection

Open:

`Shopping_Platform/src/main/java/project/ConnectionProvider.java`

Update the JDBC URL, MySQL username, and password for your local environment. Do not commit real credentials. The current source has connection details embedded in the Java class; externalize them before using the application beyond a local learning environment.

### 4. Import into Eclipse

1. Open Eclipse.
2. Choose **File → Import → Existing Projects into Workspace**.
3. Select the cloned repository's `Shopping_Platform` directory.
4. Ensure the installed JDK and Apache Tomcat 11 runtime are configured in Eclipse.
5. Add the project to the Tomcat server.

### 5. Run the application

Start the MySQL server and Tomcat server, then open:

```text
http://localhost:8080/Shopping_Platform/home.jsp
```

The deployed context path may differ depending on the Eclipse/Tomcat deployment configuration.

For the complete walkthrough and troubleshooting, see [Setup Guide](docs/SETUP.md).

## Architecture

The current implementation is a JSP-centric Java web application:

```mermaid
flowchart TD
    U[Customer / Administrator Browser] --> JSP[JSP Pages]
    JSP --> CP[ConnectionProvider]
    CP --> JDBC[JDBC]
    JDBC --> DB[(MySQL: OnlineShopping)]
    JSP --> CSS[HTML / CSS assets]
```

JSP pages render the interface and also contain request handling and SQL operations. The Java helper class `project.ConnectionProvider` creates the MySQL connection. This is a simple educational architecture; a future refactor could separate controllers, services, DAO/repository classes, and view templates.

More detail: [Architecture](docs/ARCHITECTURE.md).

## Database

The application uses these tables:

| Table | Purpose |
|---|---|
| `users` | Customer profile, sign-in, and recovery information |
| `product` | Product catalogue and active/inactive state |
| `cart` | Cart rows and order/checkout details |
| `message` | Messages submitted by customers |

The schema script is provided for a clean local setup. The existing `table/create_table.jsp` is not a reliable initialization script as some table-creation statements in it are commented out; use the SQL file in `docs/database/` instead.

## Security Notes

This repository is an educational project and should not be deployed publicly in its current form. The inspected source contains security issues that need to be addressed before production use, including SQL built with string concatenation, plain-text password handling, and credentials embedded in source code. See [Security Notes](SECURITY.md) for a prioritized checklist.

## Documentation

- [Local setup and run instructions](docs/SETUP.md)
- [Database schema and setup](docs/DATABASE.md)
- [Application architecture](docs/ARCHITECTURE.md)
- [Security notes and improvement checklist](SECURITY.md)
- [Contribution guidelines](CONTRIBUTING.md)
- [Change history](CHANGELOG.md)

## Screenshots

Screenshots have not yet been added to this repository. Add genuine screenshots of the running application under a `screenshots/` directory and link them here when available. Do not use mockups as screenshots of implemented functionality.

## Contributing

Bug reports, documentation improvements, and code contributions are welcome. Please read [CONTRIBUTING.md](CONTRIBUTING.md) before opening a pull request.

## License

This project is distributed under the MIT License. See [LICENSE](LICENSE).

## Author

**Rupam**  
GitHub: [@Rupam-07-sys](https://github.com/Rupam-07-sys)
