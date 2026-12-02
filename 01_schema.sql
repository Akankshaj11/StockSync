CREATE DATABASE IF NOT EXISTS stocksync;
USE stocksync;
CREATE TABLE categories (category_id INT PRIMARY KEY AUTO_INCREMENT, category_name VARCHAR(80) NOT NULL UNIQUE);
CREATE TABLE products (product_id INT PRIMARY KEY AUTO_INCREMENT, product_name VARCHAR(100) NOT NULL, category_id INT NOT NULL, price DECIMAL(12,2) NOT NULL CHECK(price >= 0), stock_quantity INT NOT NULL CHECK(stock_quantity >= 0), FOREIGN KEY(category_id) REFERENCES categories(category_id));
CREATE TABLE customers (customer_id INT PRIMARY KEY AUTO_INCREMENT, name VARCHAR(100) NOT NULL, email VARCHAR(150) NOT NULL UNIQUE, phone VARCHAR(20));
CREATE TABLE orders (order_id INT PRIMARY KEY AUTO_INCREMENT, customer_id INT NOT NULL, order_date DATE NOT NULL, status ENUM('Pending','Completed','Cancelled') NOT NULL DEFAULT 'Pending', FOREIGN KEY(customer_id) REFERENCES customers(customer_id));
CREATE TABLE order_items (item_id INT PRIMARY KEY AUTO_INCREMENT, order_id INT NOT NULL, product_id INT NOT NULL, quantity INT NOT NULL CHECK(quantity > 0), unit_price DECIMAL(12,2) NOT NULL CHECK(unit_price >= 0), FOREIGN KEY(order_id) REFERENCES orders(order_id), FOREIGN KEY(product_id) REFERENCES products(product_id));
