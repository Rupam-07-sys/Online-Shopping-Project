# Database Guide

## Database

The application connects to a MySQL database named `OnlineShopping`.

Initialize a fresh local database using [database/schema.sql](database/schema.sql):

```bash
mysql -u YOUR_MYSQL_USER -p < docs/database/schema.sql
```

## Tables

### `users`

Stores customer profile and account recovery fields.

| Column | Purpose |
|---|---|
| `name` | Customer name |
| `email` | Account identifier (primary key) |
| `mobileNumber` | Mobile number |
| `securityQuestion`, `answer` | Account recovery fields |
| `password` | Current application password field |
| `address`, `city`, `state`, `country` | Delivery/contact address |

### `product`

Stores product catalogue entries: `id`, `name`, `category`, `price`, and `active`.

### `cart`

Stores both unsubmitted cart rows and checkout/order information. Rows with a null `address` are treated by the application as active cart rows. Checkout populates address, dates, payment method, transaction ID, and status.

### `message`

Stores customer messages with an auto-incrementing identifier, email, subject, and body.

## Important schema compatibility note

The JSP pages use positional `SELECT *` result access in several places. The supplied schema preserves the column order expected by those pages. If columns are reordered or added, update the affected JSP queries and result access accordingly.

The existing `src/main/webapp/table/create_table.jsp` contains commented-out creation statements for some tables and executes only the message-table statement. Use the supplied SQL script for a consistent fresh database.

## Current limitations

The current application schema is intentionally kept close to the fields used by the existing JSP code. Before production use, consider adding explicit constraints and indexes, a normalized order/order-item model, foreign keys, safer date/time types, and appropriate uniqueness rules. Apply such changes together with corresponding application-code updates.
