# Architecture

## Current design

The application is a JSP-centric Java web application. The checked-in project structure contains one Java helper class, `project.ConnectionProvider`, and JSP pages that combine presentation, request processing, and JDBC operations.

```mermaid
flowchart TD
    Browser[Browser] --> Pages[JSP pages]
    Pages --> Helper[project.ConnectionProvider]
    Helper --> Driver[MySQL Connector/J]
    Driver --> DB[(MySQL OnlineShopping)]
    Pages --> Assets[HTML and CSS assets]
```

## Main areas

- **Customer pages:** registration, login, product browsing/search, cart, checkout, bill, order history, profile maintenance, password recovery, and customer messages.
- **Admin pages:** product creation/editing, order listing, cancellation/delivery updates, and message review.
- **Database helper:** `src/main/java/project/ConnectionProvider.java` loads the MySQL JDBC driver and opens a connection.
- **Web configuration:** `src/main/webapp/WEB-INF/web.xml` identifies the web application. No custom servlet mappings are declared there.

## Important implementation note

Although the project has a Java source directory, the inspected code does not implement a distinct Servlet/controller + service + DAO MVC stack. Most request handlers are JSP action pages containing Java scriptlets and SQL. Documentation should therefore describe it as a JSP/JDBC application rather than claiming a fully separated MVC architecture.

## Suggested future refactoring

1. Move request handling out of JSPs into Servlet controllers.
2. Move SQL into DAO/repository classes and business rules into service classes.
3. Keep JSPs focused on rendering.
4. Use a connection pool and configuration supplied outside source control.
5. Add automated tests for authentication, cart calculations, checkout, and order status transitions.
6. Add input validation, output encoding, CSRF protection, and role-based authorization.
