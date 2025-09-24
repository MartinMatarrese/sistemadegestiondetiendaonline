CREATE DATABASE Tienda_de_ropa_deportiva;
USE Tienda_de_ropa_deportiva;

CREATE TABLE category (
`id_category` int(6) AUTO_INCREMENT PRIMARY KEY,
`name` varchar(20) NOT NULL 
);

INSERT INTO `category` VALUES (1, "Remeras"), (2, "Camisetas"), (3, "Pantalones"), (4, "Shorts"), (5, "Zapatillas"), (6, "Camperas"), (7, "Botines"), (8, "Buzos"), (9, "Pelotas"), (10, "Conjuntos");

CREATE TABLE brands (
`id_brand` int(6) AUTO_INCREMENT PRIMARY KEY,
`name` varchar(20) NOT NULL
);

INSERT INTO `brands` VALUES (1, "Nike"), (2, "Adidas"), (3, "Puma"), (4, "Reebok"), (5, "Topper"), (6, "Fila"), (7, "Umbro"), (8, "Kappa"), (9, "Under Armour"), (10, "New Balance");

CREATE TABLE products (
`id_prod` int(10) AUTO_INCREMENT PRIMARY KEY,
`title` varchar(100) NOT NULL,
`description` text NOT NULL,
`id_category` int(40) NOT NULL,
`id_brand` int(40) NOT NULL,
`price` decimal(10,2) NOT NULL,
`stock` decimal(10,0) NOT NULL,
FOREIGN KEY(`id_category`) REFERENCES `category`(`id_category`),
FOREIGN KEY (`id_brand`) REFERENCES `brands`(`id_brand`)
);

INSERT INTO `products` (title, description, id_category, id_brand, price, stock) VALUES ('Remera', 'Remera ligera y transpirable para entrenamiento.', 1, 1, 35000.00, 50), ('Camiseta adidas oficial', 'Camiseta oficial de fútbol, de alta calidad.', 2, 2, 42000.50, 30), ('Pantalón Puma running', 'Pantalón cómodo y flexible para correr.', 3, 3, 3800.00, 40), ('Shorts Reebok', 'Shorts deportivos con buen ajuste.', 4, 4, 2700.99, 60), ('Zapatillas Under Armour', 'Zapatillas con excelente amortiguación.', 5, 5, 9500.75, 25), ('Campera Topper', 'Campera para entrenamientos al aire libre.', 6, 6, 7800.00, 15), ('Botines Fila', 'Botines para fútbol con gran agarre.', 7, 7, 6500.00, 20), ('Buzo Umbro', 'Buzo cómodo para clima frío.', 8, 8, 4200.00, 35), ('Pelota New Balance', 'Pelota oficial para partidos.', 9, 9, 1500.50, 45), ('Conjunto Kappa', 'Conjunto deportivo completo.', 10, 10, 11000.00, 10);

CREATE TABLE users (
`id_user` int(8) AUTO_INCREMENT PRIMARY KEY,
`first_name` varchar(30) NOT NULL,
`last_name` varchar(30) NOT NULL,
`email` varchar(100) NOT NULL,
`age` tinyint unsigned,
`password` varchar(255) NOT NULL,
`created_at` datetime default current_timestamp
);

INSERT INTO `users`(first_name, last_name, email, age, password) VALUES ('Juan', 'Perez', 'perezjuan@gmail.com', 28, 'pass1234'), ('María', 'Gómez', 'gomezmaria@gmail.com', 32, 'maria123'), ('Luis', 'Martinez', 'martinezluis@gmail.com', 45, 'lmart45'), ('Ana', 'Fernández', 'fernandezana@gmail.com', 27, 'ana456'), ('Carlos', 'Lopez', 'lopezcarlos@gmail.com', 38, 'car123'), ('Sofía', 'Díaz', 'diazsofia@gmail.com', 30, 'sofi789'), ('Javier', 'Torres', 'torresjavier@gmail.com', 41, 'javtor'), ('Lucía', 'Romero', 'romerolucia@gmail.com', 29, 'lucia2025'), ('Diego', 'Silva', 'silvadiego@gmail.com', 36, 'diegopass'), ('Valentina', 'Acosta', 'acostavalentina@gmail.com', 24, 'valen321');

CREATE TABLE carts (
`id_cart` int(7) AUTO_INCREMENT PRIMARY KEY,
`id_user` int(8) NOT NULL,
`created_at` datetime default current_timestamp,
FOREIGN KEY(`id_user`) REFERENCES `users`(`id_user`)
);

ALTER TABLE carts
ADD COLUMN satus ENUM("active", "pending", "completed", "cancelled")
NOT NULL DEFAULT "active"
AFTER id_user;

ALTER TABLE carts CHANGE COLUMN satus status ENUM('active','pending','completed','cancelled') NOT NULL DEFAULT 'active';
 
INSERT INTO `carts` (id_user) VALUES (1), (2), (3), (4), (5), (1), (2), (3), (4), (5);

CREATE TABLE cart_items (
`id_cart_item` int(5) AUTO_INCREMENT PRIMARY KEY,
`id_cart` int(7) NOT NULL,
`id_prod` int(10) NOT NULL,
`quantity` int default 1,
FOREIGN KEY(`id_cart`) REFERENCES `carts`(`id_cart`),
FOREIGN KEY(`id_prod`) REFERENCES `products`(`id_prod`)
);

INSERT INTO `cart_items` (id_cart, id_prod, quantity) VALUES (1, 1, 2), (1, 4, 1), (2, 2, 1), (2, 5, 1), (3, 3, 3), (4, 1, 1), (4, 6, 2), (5, 7, 1), (6, 8, 2), (6, 9, 1), (7, 10, 1), (8, 2, 2), (9, 3, 1), (9, 4, 2), (10, 5, 3);

CREATE TABLE tickets (
`id_ticket` int(6) AUTO_INCREMENT PRIMARY KEY,
`id_user` int(8) NOT NULL,
`id_cart` int(7) NOT NULL,
`total` decimal(10,2) NOT NULL,
`date` datetime default current_timestamp,
FOREIGN KEY(`id_user`) REFERENCES `users`(`id_user`),
FOREIGN KEY(`id_cart`) REFERENCES `carts`(`id_cart`)
);

INSERT INTO `tickets` (id_user, id_cart, total) VALUES (1, 1, 97001.00), (2, 2, 46200.50), (3, 3, 11400.00), (4, 4, 19100.00), (5, 5, 6500.00), (1, 6, 9900.50), (2, 7, 11000.00), (3, 8, 84000.00), (4, 9, 8100.00), (5, 10, 28500.00);

START transaction;

INSERT INTO `tickets` (id_user, id_cart, total) VALUES (2, 5, 86500.30);
INSERT INTO `tickets` (id_user, id_cart, total) VALUES (2, 5, 86500.30);

COMMIT;

CREATE TABLE addresses (
`id_address` int AUTO_INCREMENT PRIMARY KEY,
`id_user` int(8) NOT NULL,
`street` varchar(100) NOT NULL,
`city` varchar(50) NOT NULL,
`state` varchar(50) NOT NULL,
`country` varchar(50) NOT NULL,
`zip_code` varchar(15),
`type` ENUM("shipping", "billing") NOT NULL DEFAULT "shipping",
`created_at` DATETIME DEFAULT current_timestamp,
FOREIGN KEY(`id_user` ) REFERENCES `users`(`id_user`)
);

INSERT INTO addresses (id_user, street, city, state, country, zip_code, type)
VALUES 
(1, 'Av. Siempre Viva 742', 'Buenos Aires', 'CABA', 'Argentina', '1000', 'shipping'),
(1, 'Calle Falsa 123', 'Buenos Aires', 'CABA', 'Argentina', '1001', 'billing'),
(2, 'San Martín 555', 'Rosario', 'Santa Fe', 'Argentina', '2000', 'shipping'),
(3, 'Belgrano 890', 'Córdoba', 'Córdoba', 'Argentina', '5000', 'shipping'),
(4, 'Mitre 222', 'Mendoza', 'Mendoza', 'Argentina', '5500', 'billing');


CREATE TABLE payments (
`id_payment` int AUTO_INCREMENT PRIMARY KEY,
`id_ticket` int(6) NOT NULL,
`method` ENUM("credit_card", "debit_card", "mercado_pago", "paypal", "cash") NOT NULL,
`status` ENUM("pending", "approved", "rejected") NOT NULL DEFAULT "pending",
`transaction_id` varchar(100),
`amount` decimal(10,2) NOT NULL,
`date` DATETIME DEFAULT current_timestamp,
FOREIGN KEY (`id_ticket`) REFERENCES `tickets` (`id_ticket`)
);

INSERT INTO payments (id_ticket, method, status, transaction_id, amount)
VALUES
(1, 'mercado_pago', 'approved', 'MP-12345', 97001.00),
(2, 'credit_card', 'approved', 'CC-67890', 46200.50),
(3, 'paypal', 'pending', 'PP-13579', 11400.00),
(4, 'cash', 'approved', 'CASH-24680', 19100.00),
(5, 'debit_card', 'rejected', 'DC-11223', 6500.00);

START transaction;

INSERT INTO `payments` (id_ticket, method, status, transaction_id, amount) VALUES (6, 'credit_card', 'approved', 'CC-67891', 1500.00);
INSERT INTO `payments` (id_ticket, method, status, transaction_id, amount) VALUES (7, 'debit_card', 'approved', 'DC-11224', 3200.50);
INSERT INTO `payments` (id_ticket, method, status, transaction_id, amount) VALUES (8, 'mercado_pago', 'pending', 'MP-12346', 890.75);
INSERT INTO `payments` (id_ticket, method, status, transaction_id, amount) VALUES (9, 'paypal', 'rejected', 'PP-13580', 2500.00);
INSERT INTO `payments` (id_ticket, method, status, transaction_id, amount) VALUES (10, 'cash', 'approved', 'CASH-24681', 500.00);
INSERT INTO `payments` (id_ticket, method, status, transaction_id, amount) VALUES (13, 'credit_card', 'approved', 'CC-67892', 7600.90);
INSERT INTO `payments` (id_ticket, method, status, transaction_id, amount) VALUES (14, 'mercado_pago', 'pending', 'MP-12347', 2100.75);

COMMIT;

CREATE TABLE reviews (
`id_review` int AUTO_INCREMENT PRIMARY KEY,
`id_user` int(8) NOT NULL,
`id_prod` int(10) NOT NULL,
`rating` TINYINT UNSIGNED NOT NULL CHECK (rating BETWEEN 1 AND 5),
`comment` text,
`created_at` DATETIME DEFAULT current_timestamp,
FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`),
FOREIGN KEY (`id_prod`) REFERENCES `products` (`id_prod`)
);

INSERT INTO reviews (id_user, id_prod, rating, comment)
VALUES
(1, 1, 5, 'Excelente calidad de la remera, muy cómoda.'),
(2, 2, 4, 'La camiseta está muy buena, pero es un poco cara.'),
(3, 3, 5, 'El pantalón Puma es perfecto para correr.'),
(4, 4, 3, 'Los shorts son cómodos pero el material podría ser mejor.'),
(5, 5, 4, 'Las zapatillas tienen buena amortiguación, recomendadas.');

CREATE VIEW view_products AS
SELECT p.id_prod, p.title, p.price, p.stock, b.name AS brand, c.name AS category
FROM products p
JOIN brands b ON p.id_brand = b.id_brand
JOIN category c ON p.id_category = c.id_category;

CREATE VIEW view_tickets_payments AS
SELECT t.id_ticket, u.first_name, u.last_name, t.total, p.method, p.status
FROM tickets t
JOIN users u ON t.id_user = u.id_user
JOIN payments p ON t.id_ticket = p.id_ticket;


CREATE VIEW view_active_carts AS
SELECT c.id_cart, u.first_name, u.last_name, COUNT(ci.id_cart_item) AS total_items
FROM carts c
JOIN users u ON c.id_user = u.id_user
LEFT JOIN cart_items ci ON c.id_cart = ci.id_cart
WHERE c.status = 'active'
GROUP BY c.id_cart, u.first_name, u.last_name;

CREATE VIEW view_low_stock_products AS
SELECT p.id_prod, p.title, p.stock, b.name AS brand, c.name AS category
FROM products p
JOIN brands b ON p.id_brand = b.id_brand
JOIN category c ON p.id_category = c.id_category
WHERE p.stock < 10;

CREATE VIEW view_product_reviews AS
SELECT r.id_review, u.first_name, u.last_name, p.title AS product, r.rating, r.comment, r.created_at
FROM reviews r
JOIN users u ON r.id_user = u.id_user
JOIN products p ON r.id_prod = p.id_prod;

DELIMITER //
CREATE FUNCTION total_stock() RETURNS INT
DETERMINISTIC
BEGIN
  DECLARE total INT;
  SELECT SUM(stock) INTO total FROM products;
  RETURN total;
END;
//
DELIMITER ;

DELIMITER //
CREATE FUNCTION total_sales() RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
	DECLARE total DECIMAL(10,2);
    SELECT SUM(total) INTO total FROM tickets;
    RETURN IFNULL(total,0);
END;
//
DELIMITER ;

DELIMITER //
CREATE PROCEDURE create_cart(IN userId INT)
BEGIN
  INSERT INTO carts (id_user, status) VALUES (userId, 'active');
END;
//
DELIMITER ;

CALL create_cart(1);

DELIMITER //
CREATE PROCEDURE add_to_cart(IN cartId INT, IN prodId INT, IN qty INT)
BEGIN 
	INSERT INTO cart_items (id_cart, id_prod, quantity)
    VALUES (cartId, prodId, qty);
END;
//
DELIMITER ;

CALL add_to_cart(1, 5, 2);

DELIMITER //
CREATE TRIGGER trg_update_stock
AFTER INSERT ON cart_items
FOR EACH ROW
BEGIN
  UPDATE products
  SET stock = stock - NEW.quantity
  WHERE id_prod = NEW.id_prod;
END;
//
DELIMITER ;

DELIMITER //
CREATE TRIGGER trg_restore_stock
AFTER DELETE ON cart_items
FOR EACH ROW
BEGIN
	UPDATE products
    SET stock = stock + OLD.quantity
    WHERE id_prod = OLD.id_prod;
END;
//
DELIMITER ;