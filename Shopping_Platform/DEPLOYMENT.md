# Free demo deployment (Tomcat + Render + remote MySQL-compatible DB)

This project is a JSP application with MySQL JDBC. The Docker configuration in this folder packages the web app into Tomcat 11 and compiles Java sources during the image build.

## Important limitations

- Render's free web service sleeps after 15 minutes without inbound traffic and may take about a minute to wake up.
- Render does not offer free MySQL hosting. Its free Postgres expires after 30 days, and Postgres is not a drop-in replacement for this app's MySQL JDBC code.
- For a $0 demo, use a separate MySQL-compatible database provider with a free tier. TiDB Cloud Starter is one possible MySQL-protocol option; verify its current limits, region, TLS settings, and SQL compatibility before importing the schema.
- This is a student/demo deployment, not production-ready. The application still contains legacy JSP/scriptlet SQL and security issues that must be fixed before handling real customer data or payments.

## 1. Create the database

1. Create a free MySQL-compatible database with public/TLS connectivity (for example, TiDB Cloud Starter).
2. Create a database/schema named OnlineShopping if the provider does not create one for you.
3. Import docs/database/schema.sql from the repository root, then verify every table and column against the JSP queries. The SQL file is a starting point and must be validated against the actual application.
4. Create a dedicated application database user with only the permissions the app needs. Do not use a root/admin database account.
5. Copy the provider's JDBC connection details. The full JDBC URL must begin with jdbc:mysql:// and include the provider-required TLS parameters. For TiDB Cloud Starter, the port is 4000 and TLS is required. A typical Connector/J URL is `jdbc:mysql://YOUR_HOST:4000/OnlineShopping?sslMode=VERIFY_IDENTITY`; use the exact host and connection settings shown in its dashboard. TiDB usernames include the instance prefix (copy the complete username from its Connect dialog). Java's system trust store is normally sufficient for TiDB Cloud's public certificate.

## 2. Deploy on Render

1. Push this repository to GitHub.
2. Sign in to Render and choose New → Blueprint.
3. Select this repository. Render should detect the root-level render.yaml file; it sets the service root directory to Shopping_Platform.
4. Create the service using the Free plan.
5. In the service's Environment settings, add these secret values:
   - DB_URL: complete JDBC URL, including database name and required TLS query parameters.
   - DB_USER: database username supplied by the provider.
   - DB_PASSWORD: database password supplied by the provider.
6. Deploy. Check the Render build and runtime logs if deployment fails.
7. Open the generated https://...onrender.com/ URL. The application root should forward to home.jsp.

Never commit real credentials, .env files, database exports, or private keys to Git.

## 3. Local Docker test

From the Shopping_Platform directory:

    docker build -t online-shopping-jsp .
    docker run --rm -p 8080:8080 \
      -e DB_URL='jdbc:mysql://DB_HOST:DB_PORT/OnlineShopping?YOUR_TLS_OPTIONS' \
      -e DB_USER='YOUR_DB_USER' \
      -e DB_PASSWORD='YOUR_DB_PASSWORD' \
      online-shopping-jsp

Open http://localhost:8080/.

## 4. Smoke-test after deployment

- Homepage loads and product listing queries succeed.
- Sign-up and login work.
- Product details and search work.
- Cart add/update/remove works.
- Checkout and order history work.
- Admin actions work only for an authorized admin account.
- Refresh/restart the service and confirm database records remain in the external database.

If the app starts but pages show SQL errors, inspect the database schema and JDBC URL/TLS settings first.

## 5. Before making it public

This codebase was built as a JSP learning project. Before real use, replace concatenated SQL with PreparedStatement, hash passwords using a modern password-hashing algorithm, remove hard-coded admin credentials, add server-side authorization and CSRF protection, encode user-controlled output, and use a real payment provider rather than treating a payment method/transaction text field as payment processing.
