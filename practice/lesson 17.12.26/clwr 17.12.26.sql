-- CREATE SCHEMA adv17;

-- SET search_path TO adv17, pq_catalog

-- CREATE TABLE customers (
-- 	customer_id integer PRIMARY KEY,
-- 	full_name text NOT NULL
-- );

-- CREATE TABLE products (
-- 	product_id integer PRIMARY KEY,
-- 	title text NOT NULL
-- );

-- CREATE TABLE orders (
-- 	orser_id integer PRIMARY KEY,
-- 	customer_id integer NOT NULL REFERENCES customers(customer_id),
-- 	order_date date NOT NULL,
-- 	status text NOT NULL CHECK (status IN ('paid', 'cancelled', 'pending'))
-- );

-- CREATE TABLE order_items (
-- 	order_id integer REFERENCES orders(order_id),
-- 	product_id integer REFERENCES products(product_id),
-- 	quantity integer NOT NULL CHECK (quantity > 0),
-- 	sale_price numeric(10,2) NOT NULL CHECK (sale_price >= 0),
-- 	PRIMARY KEY (order_id, products_id)
-- )

-- INSERT INTO customers VALUES
--     (1,'Анна'), (2,'Борис'), (3,'Вера'),
--     (4,'Глеб'), (5,'Дина');

-- INSERT INTO products VALUES
--     (10,'Ноутбук',50000), (20,'Мышь',1500),
--     (30,'Клавиатура',3000), (40,'Монитор',12000),
--     (50,'USB-хаб',2000);

-- INSERT INTO orders VALUES
--     (101,1,'2026-12-01','paid'),
--     (102,1,'2026-12-03','paid'),
--     (103,2,'2026-12-03','paid'),
--     (104,3,'2026-12-04','paid'),
--     (105,3,'2026-12-05','cancelled'),
--     (106,4,'2026-12-05','pending'),
--     (107,2,'2026-12-06','paid');

-- INSERT INTO order_items VALUES
--     (101,10,1,50000), (101,20,2,1500),
--     (102,30,1,3000), (103,20,1,1400),
--     (103,30,1,3000), (104,40,1,12000),
--     (105,50,1,1900), (106,20,1,1500),
--     (107,30,1,3000), (107,20,1,1400);

-- SELECT product_id, title, price
-- FROM products
-- WHERE price > (SELECT AVG(price) FROM products)
-- ORDER BY product_id;

-- SELECT customer_id, full_name
-- FROM customers
-- WHERE customer_id IN (
-- 	SELECT customer_id FROM orders WHERE status = 'paid'
-- )
-- ORDER BY customer_id;

-- SELECT c.customer_id, c.full_name
-- FROM customers c
-- WHERE EXISTS (
-- 	SELECT 1 FROM orders o
-- 		WHERE o.customer_id = c.customer_id
-- 			AND o.status = 'paid'
-- )
-- ORDER BY c.customer_id;

-- SELECT c.customer_id, c.full_name
-- FROM customers c
-- WHERE NOT EXISTS (
-- 	SELECT 1 FROM orders o
-- 		WHERE o.customer_id = c.customer_id
-- 			AND o.status = 'paid'
-- )
-- ORDER BY c.customer_id;

-- SELECT AVG(t.order_total) AS avg_order_check
-- FROM (
-- 	SELECT o.order_id,
-- 		SUM(oi.quantity * oi.sale_price) AS order_total
-- 	FROM orders o
-- 	JOIN order_items oi ON oi.order_id = o.order_id
-- 	WHERE o.status = 'paid'
-- 	GROUP BY o.order_id
-- ) AS t;

-- SELECT DISTINCT customer_id FROM orders
-- WHERE status = 'paid' AND order_date <= '2026-12-03'
-- UNION
-- SELECT DISTINCT customer_id FROM orders
-- WHERE status = 'paid' AND order_date >= '2026-12-04'
-- ORDER BY customer_id;

-- UNION       Объединение с удалением повторов
-- UNION ALL   Объединение с сохранением повторов
-- INTERSECT   Общие строки двух наборов
-- EXCEPT      Строки первого набора, отсутствующие во втором

-- SELECT DISTINCT customer_id FROM orders
-- WHERE status = 'paid' AND order_date <= '2026-12-03'
-- UNION
-- SELECT DISTINCT customer_id FROM orders
-- WHERE status = 'paid' AND order_date >= '2026-12-04'
-- ORDER BY customer_id;

-- -- UNION       Объединение с удалением повторов
-- -- UNION ALL   Объединение с сохранением повторов
-- -- INTERSECT   Общие строки двух наборов
-- -- EXCEPT      Строки первого набора, отсутствующие во втором

-- -- CTE (Common Table Expression)

-- WITH paid_totals AS (
--     SELECT o.order_id, o.customer_id,
--            SUM(oi.quantity * oi.sale_price) AS total
--     FROM orders o
--     JOIN order_items oi ON oi.order_id = o.order_id
--     WHERE o.status = 'paid'
--     GROUP BY o.order_id, o.customer_id
-- )
-- SELECT order_id, total
-- FROM paid_totals
-- WHERE total > (SELECT AVG(total) FROM paid_totals)
-- ORDER BY order_id;

-- WITH customer_totals AS (
--     -- Шаг 1: считаем, сколько всего денег принёс каждый платящий клиент
--     SELECT o.customer_id,
--            SUM(oi.quantity * oi.sale_price) AS total_spent
--     FROM orders o
--     JOIN order_items oi ON oi.order_id = o.order_id
--     WHERE o.status = 'paid'
--     GROUP BY o.customer_id
-- ),
-- average_spend AS (
--     -- Шаг 2: считаем среднее по результатам Шага 1
--     SELECT AVG(total_spent) AS avg_val
--     FROM customer_totals
-- )
-- -- Шаг 3: соединяем с именами клиентов и фильтруем по порогу из Шага 2
-- SELECT c.customer_id,
--        c.full_name,
--        ct.total_spent
-- FROM customer_totals ct
-- JOIN customers c ON c.customer_id = ct.customer_id
-- CROSS JOIN average_spend av
-- WHERE ct.total_spent > av.avg_val
-- ORDER BY ct.total_spent DESC;