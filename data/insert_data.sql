INSERT INTO categories (category_name) VALUES
('Eletrônicos'),
('Roupas'),
('Alimentos'),
('Móveis');

INSERT INTO customers (name, city, state) VALUES
('João Silva', 'São Paulo', 'SP'),
('Maria Souza', 'Rio de Janeiro', 'RJ'),
('Carlos Lima', 'Curitiba', 'PR'),
('Ana Costa', 'Florianópolis', 'SC'),
('Pedro Rocha', 'Porto Alegre', 'RS');

INSERT INTO products (product_name, category_id, price) VALUES
('Notebook', 1, 3500),
('Celular', 1, 2000),
('Camiseta', 2, 80),
('Sofá', 4, 1200),
('Arroz', 3, 25),
('Feijão', 3, 10);

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2024-01-10'),
(2, '2024-01-12'),
(3, '2024-01-15'),
(1, '2024-02-01'),
(4, '2024-02-05'),
(5, '2024-02-10');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 5, 2),
(2, 2, 1),
(3, 3, 3),
(4, 4, 1),
(5, 1, 1),
(6, 6, 5);