# Local Setup Guide

These instructions describe a local development setup for the current Eclipse Dynamic Web Project.

## Requirements

- JDK 25, matching the JavaSE-25 project classpath setting.
- Eclipse IDE for Enterprise Java and Web Developers.
- Apache Tomcat 11 runtime.
- MySQL Server 8.x.
- Git.

The project includes MySQL Connector/J 8.0.31 at `src/main/webapp/WEB-INF/lib/mysql-connector-j-8.0.31.jar`.

## 1. Clone

```bash
git clone https://github.com/Rupam-07-sys/Online-Shopping-Project.git
cd Online-Shopping-Project
```

## 2. Create the database

Open MySQL Workbench or a MySQL command-line client and execute:

```bash
mysql -u YOUR_MYSQL_USER -p < docs/database/schema.sql
```

The script creates the `OnlineShopping` database and its application tables.

## 3. Set database credentials

Edit `Shopping_Platform/src/main/java/project/ConnectionProvider.java` and set the JDBC URL, database username, and password for your machine.

The current helper uses a local MySQL URL for database `OnlineShopping`. Keep secrets out of Git. The code currently reads credentials from literals, so treat this as a local-only configuration until it is refactored to read environment variables or an external properties file.

## 4. Import the Eclipse project

1. Launch Eclipse.
2. Select **File → Import → General → Existing Projects into Workspace** (or the Dynamic Web Project import option available in your Eclipse version).
3. Browse to the repository's `Shopping_Platform` folder.
4. Confirm that Eclipse recognizes `Shopping_Platform` as a web project.
5. In **Window → Preferences → Java → Installed JREs**, configure JDK 25.
6. In **Window → Preferences → Server → Runtime Environments**, add Apache Tomcat 11.
7. Verify the project targets the configured Tomcat runtime.

## 5. Deploy and run

1. Open the **Servers** view in Eclipse.
2. Create or select a Tomcat 11 server.
3. Add `Shopping_Platform` to the server.
4. Start the MySQL service.
5. Start Tomcat.
6. Open the deployed JSP page:

```text
http://localhost:8080/Shopping_Platform/home.jsp
```

The context path can vary if it is changed in the Eclipse deployment settings.

## Troubleshooting

| Problem | What to check |
|---|---|
| MySQL connection fails | MySQL is running; database exists; JDBC URL, username, and password are correct |
| JDBC driver not found | Connector/J JAR is present in `WEB-INF/lib` and included in the deployed app |
| HTTP 404 | Tomcat context path is correct and `home.jsp` is deployed |
| JSP compilation error | JDK/Tomcat compatibility and Eclipse project facets/runtime settings |
| Database table not found | Run `docs/database/schema.sql` against the same MySQL instance configured in `ConnectionProvider.java` |

## Notes

- The project does not currently include a Maven `pom.xml` or Gradle build file; import and run it as an Eclipse web project.
- Do not expose the local development server to the public internet.
- The current implementation has security limitations. Review [../SECURITY.md](../SECURITY.md) before using real customer information.
