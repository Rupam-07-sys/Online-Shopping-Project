-- Local development schema for Online-Shopping-Project.
-- Run with: mysql -u YOUR_MYSQL_USER -p < docs/database/schema.sql
-- This schema follows the column names and order referenced by the current JSP pages.

CREATE DATABASE IF NOT EXISTS OnlineShopping
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE OnlineShopping;

CREATE TABLE IF NOT EXISTS users (
    name VARCHAR(100),
    email VARCHAR(100) NOT NULL PRIMARY KEY,
    mobileNumber BIGINT,
    securityQuestion VARCHAR(200),
    answer VARCHAR(200),
    password VARCHAR(100),
    address VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS product (
    id INT NOT NULL PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(200),
    price INT,
    active VARCHAR(10)
);

CREATE TABLE IF NOT EXISTS cart (
    email VARCHAR(200),
    product_id INT,
    quantity INT,
    price INT,
    total INT,
    address VARCHAR(500),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100),
    mobileNumber BIGINT,
    orderDate DATETIME,
    deliveryDate DATETIME,
    paymentMethod VARCHAR(100),
    transactionId VARCHAR(100),
    status VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS message (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(100),
    subject VARCHAR(100),
    body VARCHAR(1000)
);

-- Note: This schema is for local development and compatibility with the current
-- application code. It intentionally does not add foreign keys or alter the
-- application's existing order/cart model. Review docs/DATABASE.md before
-- changing column order or constraints.
