-- Sample users
INSERT INTO users (name, role, email, password) VALUES
('Alice Executive', 'executive', 'alice@org.com', 'password1'),
('Bob Manager', 'manager', 'bob@org.com', 'password2'),
('Carol Employee', 'employee', 'carol@org.com', 'password3'),
('Dave Stakeholder', 'stakeholder', 'dave@org.com', 'password4');

-- Sample raw materials
INSERT INTO raw_materials (name, quantity, unit) VALUES
('Steel', 1000, 'kg'),
('Plastic', 500, 'kg'),
('Copper', 200, 'kg');

-- Sample products
INSERT INTO products (name, description, quantity, unit) VALUES
('Widget A', 'Standard widget', 100, 'pcs'),
('Gadget B', 'Advanced gadget', 50, 'pcs');

-- Sample production orders
INSERT INTO production_orders (product_id, quantity, status) VALUES
(1, 50, 'pending'),
(2, 20, 'in_progress');

-- Sample inventory
INSERT INTO inventory (item_type, item_id, quantity) VALUES
('raw_material', 1, 1000),
('raw_material', 2, 500),
('product', 1, 100),
('product', 2, 50);

-- Sample sales
INSERT INTO sales (product_id, quantity, customer) VALUES
(1, 10, 'Customer X'),
(2, 5, 'Customer Y');