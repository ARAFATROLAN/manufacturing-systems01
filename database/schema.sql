-- Users table: stores all users and their roles
CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  role ENUM('executive', 'manager', 'employee', 'stakeholder') NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL
);

-- Raw materials table: stores raw material info
CREATE TABLE raw_materials (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  quantity INT NOT NULL,
  unit VARCHAR(20)
);

-- Products table: stores finished products
CREATE TABLE products (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  description TEXT,
  quantity INT NOT NULL,
  unit VARCHAR(20)
);

-- Production orders table: tracks production processes
CREATE TABLE production_orders (
  id INT AUTO_INCREMENT PRIMARY KEY,
  product_id INT NOT NULL,
  quantity INT NOT NULL,
  status ENUM('pending', 'in_progress', 'completed') DEFAULT 'pending',
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Inventory table: tracks stock of raw materials and products
CREATE TABLE inventory (
  id INT AUTO_INCREMENT PRIMARY KEY,
  item_type ENUM('raw_material', 'product') NOT NULL,
  item_id INT NOT NULL,
  quantity INT NOT NULL,
  last_updated DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Sales table: records sales transactions
CREATE TABLE sales (
  id INT AUTO_INCREMENT PRIMARY KEY,
  product_id INT NOT NULL,
  quantity INT NOT NULL,
  sale_date DATETIME DEFAULT CURRENT_TIMESTAMP,
  customer VARCHAR(100),
  FOREIGN KEY (product_id) REFERENCES products(id)
);