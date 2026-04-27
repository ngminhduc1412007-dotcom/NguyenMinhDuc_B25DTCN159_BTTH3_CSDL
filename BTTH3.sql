CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    address VARCHAR(255),
    customer_type VARCHAR(10) NOT NULL CHECK (customer_type IN ('Normal', 'VIP'))
);

CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category_id INT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(category_id),
    price DECIMAL(10,2) NOT NULL CHECK (price > 0),
    stock INT NOT NULL CHECK (stock >= 0)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    order_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL CHECK (status IN ('completed', 'cancelled'))
);

CREATE TABLE order_details (
    order_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    product_id INT NOT NULL,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL
);

INSERT INTO categories(category_name) VALUES
('Nước giải khát'),
('Thực phẩm'),
('Mỹ phẩm'),
('Điện tử');

INSERT INTO customers(full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '0901', 'Ha Noi', 'VIP'),
('Tran Van B', '0902', 'Ha Noi', 'Normal'),
('Le Van C', '0903', 'HCM', 'VIP'),
('Pham Van D', '0904', 'Da Nang', 'Normal'),
('Hoang Van E', '0905', 'Hue', 'Normal'),
('Nguyen Van F', '0906', 'Hai Phong', 'Normal'),
('Tran Van G', '0907', 'Can Tho', 'Normal');

INSERT INTO products(product_name, category_id, price, stock) VALUES
('Coca Cola', 1, 10000, 50),
('Pepsi', 1, 12000, 30),
('Nuoc Cam', 1, 15000, 0),
('Milk', 2, 20000, 40),
('Bread', 2, 15000, 20),
('Shampoo', 3, 80000, 10),
('Soap', 3, 20000, 15),
('Phone', 4, 5000000, 5);

INSERT INTO orders(customer_id, order_date, status) VALUES
(1, '2024-01-01', 'completed'),
(2, '2024-01-02', 'completed'),
(3, '2024-01-03', 'cancelled'),
(1, '2024-01-04', 'completed'),
(4, '2024-01-05', 'completed');

INSERT INTO order_details(order_id, product_id, quantity, unit_price) VALUES
(1, 1, 2, 10000),
(1, 2, 1, 12000),
(2, 4, 3, 20000),
(3, 8, 1, 5000000),
(4, 5, 2, 15000),
(5, 6, 1, 80000);

SELECT SUM(od.quantity * od.unit_price) AS total_revenue
FROM orders o
JOIN order_details od
ON o.order_id = od.order_id
WHERE o.status = 'completed';

SELECT c.category_name, COUNT(p.product_id) AS total_products, AVG(p.price) AS average_price
FROM categories c
JOIN products p
ON c.category_id = p.category_id
GROUP BY c.category_name;

SELECT c.full_name, SUM(od.quantity * od.unit_price) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_details od
ON o.order_id = od.order_id
WHERE o.status = 'completed'
GROUP BY c.customer_id, c.full_name
HAVING SUM(od.quantity * od.unit_price) > 500000;

SELECT product_name, price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);