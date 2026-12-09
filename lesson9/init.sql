CREATE DATABASE IF NOT EXISTS shopdb CHARACTER SET utf8mb4;
USE shopdb;

CREATE TABLE customers (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL
);
CREATE TABLE products (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(100) NOT NULL,
  price DECIMAL(10,2) NOT NULL
);
CREATE TABLE orders (
  id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT NOT NULL,
  product_id INT NOT NULL,
  qty INT NOT NULL,
  FOREIGN KEY (customer_id) REFERENCES customers(id),
  FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (name, email) VALUES
  ('Иван Петров','ivan@example.com'),
  ('Анна Смирнова','anna@example.com'),
  ('Олег Сидоров','oleg@example.com');
INSERT INTO products (title, price) VALUES
  ('Клавиатура',1500.00),('Мышь',700.00),('Монитор',12000.00);
INSERT INTO orders (customer_id, product_id, qty) VALUES
  (1,1,1),(2,3,1),(3,2,2),(1,2,1);