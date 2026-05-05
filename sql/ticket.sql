-- Création de la BDD
CREATE DATABASE IF NOT EXISTS ticket CHARSET utf8mb4;

USE ticket;

-- Création des tables et contraintes

CREATE TABLE IF NOT EXISTS category(
id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
category_name VARCHAR(50) UNIQUE NOT NULL
)ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS product(
id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
product_name VARCHAR(50) NOT NULL,
price DECIMAL(5,2) NOT NULL,
`description` VARCHAR(255) NOT NULL,
category_id INT NOT NULL,
CONSTRAINT fk_to_complete_category
FOREIGN KEY(category_id) REFERENCES category(id)
ON DELETE CASCADE
)ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS seller(
id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
firstname VARCHAR(50) NOT NULL,
lastname VARCHAR(50) NOT NULL
)ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS receipt(
id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
created_at DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL,
seller_id INT NOT NULL,
CONSTRAINT fk_to_sell_seller
FOREIGN KEY(seller_id) REFERENCES seller(id)
ON DELETE CASCADE
)ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS product_quantity(
id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
qtx INT NOT NULL DEFAULT 1,
product_id INT NOT NULL,
receipt_id INT NOT NULL,
CONSTRAINT fk_to_add_product
FOREIGN KEY(product_id) REFERENCES product(id)
ON DELETE CASCADE,
CONSTRAINT fk_to_assign_receipt
FOREIGN KEY(receipt_id) REFERENCES receipt(id)
ON DELETE CASCADE
)ENGINE=InnoDB;

-- Contrainte de validation
ALTER TABLE product
ADD CONSTRAINT ck_product_price_positive
CHECK(price > 0);

ALTER TABLE category
ADD CONSTRAINT ck_length_min_category_name
CHECK(length(category_name) > 1);

ALTER TABLE receipt
ADD CONSTRAINT ck_created_at_not_in_past
CHECK(YEAR(created_at) >= 2025);

-- Insérer 5 catégories
INSERT INTO category (category_name) VALUES	("film"), ("series"), ("jeux"), ("sport"), ("documentaire");

-- Insérer 10 articles
INSERT INTO product (product_name, price, `description`, category_id) VALUES ('Eau minérale', 1.20, 'Eau minérale - catégorie Boissons', 1);
INSERT INTO product (product_name, price, `description`, category_id) VALUES ('Jus d''orange', 2.50, 'Jus d''orange - catégorie Boissons', 1);
INSERT INTO product (product_name, price, `description`, category_id) VALUES ('Soda cola', 1.80, 'Soda cola - catégorie Boissons', 1);
INSERT INTO product (product_name, price, `description`, category_id) VALUES ('Thé glacé', 2.10, 'Thé glacé - catégorie Boissons', 1);
INSERT INTO product (product_name, price, `description`, category_id) VALUES ('Café froid', 2.30, 'Café froid - catégorie Boissons', 1);
INSERT INTO product (product_name, price, `description`, category_id) VALUES ('Chips nature', 1.50, 'Chips nature - catégorie Snacks', 2);
INSERT INTO product (product_name, price, `description`, category_id) VALUES ('Barre chocolatée', 1.20, 'Barre chocolatée - catégorie Snacks', 2);
INSERT INTO product (product_name, price, `description`, category_id) VALUES ('Biscuits sablés', 2.00, 'Biscuits sablés - catégorie Snacks', 2);
INSERT INTO product (product_name, price, `description`, category_id) VALUES ('Popcorn salé', 1.70, 'Popcorn salé - catégorie Snacks', 2);
INSERT INTO product (product_name, price, `description`, category_id) VALUES ('Noix mélangées', 3.50, 'Noix mélangées - catégorie Snacks', 2);
INSERT INTO product (product_name, price, `description`, category_id) VALUES ('Baguette', 1.10, 'Baguette - catégorie Boulangerie', 3);
INSERT INTO product (product_name, price, `description`, category_id) VALUES ('Croissant', 1.30, 'Croissant - catégorie Boulangerie', 3);
INSERT INTO product (product_name, price, `description`, category_id) VALUES ('Pain complet', 2.20, 'Pain complet - catégorie Boulangerie', 3);
INSERT INTO product (product_name, price, `description`, category_id) VALUES ('Muffin chocolat', 2.40, 'Muffin chocolat - catégorie Boulangerie', 3);
INSERT INTO product (product_name, price, `description`, category_id) VALUES ('Brioche', 3.00, 'Brioche - catégorie Boulangerie', 3);
INSERT INTO product (product_name, price, `description`, category_id) VALUES ('Lait demi-écrémé', 1.60, 'Lait demi-écrémé - catégorie Produits laitiers', 4);
INSERT INTO product (product_name, price, `description`, category_id) VALUES ('Yaourt nature', 1.00, 'Yaourt nature - catégorie Produits laitiers', 4);
INSERT INTO product (product_name, price, `description`, category_id) VALUES ('Fromage frais', 2.80, 'Fromage frais - catégorie Produits laitiers', 4);
INSERT INTO product (product_name, price, `description`, category_id) VALUES ('Beurre doux', 2.50, 'Beurre doux - catégorie Produits laitiers', 4);
INSERT INTO product (product_name, price, `description`, category_id) VALUES ('Crème dessert', 1.90, 'Crème dessert - catégorie Produits laitiers', 4);
INSERT INTO product (product_name, price, `description`, category_id) VALUES ('Savon liquide', 2.20, 'Savon liquide - catégorie Hygiène', 5);
INSERT INTO product (product_name, price, `description`, category_id) VALUES ('Shampoing', 3.80, 'Shampoing - catégorie Hygiène', 5);
INSERT INTO product (product_name, price, `description`, category_id) VALUES ('Dentifrice', 2.60, 'Dentifrice - catégorie Hygiène', 5);
INSERT INTO product (product_name, price, `description`, category_id) VALUES ('Gel douche', 3.20, 'Gel douche - catégorie Hygiène', 5);
INSERT INTO product (product_name, price, `description`, category_id) VALUES ('Déodorant', 4.00, 'Déodorant - catégorie Hygiène', 5);
INSERT INTO product (product_name, price, `description`, category_id) VALUES ('test', 0.7, 'test', 5);
-- Insérer 3 vendeurs 
INSERT INTO seller (firstname, lastname) VALUES ("Jean","Dupont"), ("Alice", "Martin"), ("Lucas", "Morel");

-- Insérer 10 tickets
INSERT INTO receipt (created_at, seller_id) VALUES 
('2026-10-01 10:30:00', 1),
('2025-10-01 11:15:22', 2),
('2025-10-02 09:05:00', 1),
('2025-10-02 14:45:10', 3),
('2025-10-03 16:20:00', 2),
('2025-10-04 10:00:00', 2),
('2025-10-05 18:12:45', 3),
('2025-10-06 12:30:00', 3),
('2025-10-07 08:55:12', 1),
('2025-10-07 15:20:00', 1);

-- Assigner 3 produits à chaque ticket
INSERT INTO product_quantity (qtx, product_id, receipt_id) VALUES (1, 1, 1), (3, 2, 1), (2, 3, 1);

-- ajouter 1 € pour chaque produit dont le prix est compris entre 1.2 et 5.90 €
UPDATE product SET price = price + 1  WHERE price BETWEEN 1.2 AND 5.90;

-- créer une category modif
INSERT INTO category (category_name) VALUES	("modif");

-- changer la category de tous les produits dont l'id_category est plus grand que 2 par la nouvelle category modif,
UPDATE product SET category_id = 6 WHERE category_id > 2;

-- intervertir le prenom et le nom de tous les vendeurs
UPDATE seller s1 
JOIN seller s2 ON s1.id = s2.id
SET s1.firstname = s2.lastname, s1.lastname = s2.firstname; 

-- ajouter un jours à la date de tous les tickets de 2026
UPDATE receipt SET created_at = DATE_ADD(created_at, INTERVAL 1 day) WHERE extract(year FROM created_at) = 2026;

-- soustraire 2 jours à la date de tous les tickets de 2025
UPDATE receipt SET created_at = DATE_SUB(created_at, INTERVAL 2 day) WHERE extract(year FROM created_at) = 2025;

-- Supprimer : tous les produits dont le tarif est inférieur à 0.80 €
DELETE FROM product WHERE price < 0.80;

-- Supprimer : supprimer les vendeurs qui n'ont jamais été assigné à un ticket
DELETE FROM seller s
LEFT JOIN receipt r ON r.id = s.seller_id;
