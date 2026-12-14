-- CREATE SCHEMA p14_dql;
-- CREATE TABLE p14_dql.tickets(
-- 	ticket_id integer PRIMARY KEY,
-- 	title text NOT NULL,
-- 	category text NOT NULL,
-- 	status text NOT NULL,
-- 	priority integer NOT NULL CHECK (priority BETWEEN 1 AND 3), -- проверяет что число >= 1 и <=3
-- 	estimate numeric(10, 2),
-- 	opened_on date NOT NULL,
-- 	contact text
-- );

-- INSERT INTO p14_dql.tickets VALUES
-- 	(1, 'Замена экрана', 'Ремонт', 'open', 3, 5000, '2026-12-01', '70001'),
-- 	(2, 'Диагностика ПК', 'Диагностика', 'closed', 1, 1200, '2026-12-02', NULL),
-- 	(3, 'Ремонт клавиатуры', 'Ремонт', 'open', 2, NULL, '2026-12-03', '70003'),
-- 	(4, 'Настройка сети', 'Настройка', 'in_progress', 3, 2500, '2026-12-04', '70004'),
-- 	(5, 'Диагностика ноутбука', 'Диагностика', 'open', 2, 0, '2026-12-05', NULL),
-- 	(6, 'Замена кабеля', 'Ремонт', 'closed', 1, 800, '2026-12-06', '70006'),
-- 	(7, 'Настройка ПО', 'Настройка', 'open', 2, 2500, '2026-12-07', '70007'),
-- 	(8, 'Чистка ПК', 'Ремонт', 'closed', 2, NULL, '2026-12-08', NULL);

-- SELECT ticket_id, title, estimate * 1.10 AS estimate_with_fee -- делаем псевдомни без изменения таблицы самой
-- FROM p14_dql.tickets
-- ORDER BY ticket_id;

-- SELECT DISTINCT category --возварщает только уникальные значения 
-- FROM p14_dql.tickets
-- ORDER BY category;

-- SELECT ticket_id, title
-- FROM p14_dql.tickets
-- WHERE status = 'open' AND (priority >= 2 OR estimate = 0) -- фильтрация
-- ORDER BY ticket_id;

-- -- SELECT это своего рода проекция из самой базы данных на некоторы данные

-- SELECT ticket_id, title
-- FROM p14_dql.tickets
-- WHERE opened_on BETWEEN '2026-12-02' AND '2026-12-07'
-- 	AND category IN ('Ремонт', 'Настройка')
-- 	AND title ILIKE '%a%' -- есть буква а в любом месте строки, а еще айлак это без учета регистра
-- ORDER BY ticket_id;

-- SELECT ticket_id, estimate,
--     COALESCE(estimate, 0) AS estimate_display, -- вместо нулла подставляет значение 0
--     COALESCE(contact, 'Не указан') AS contact_display,
--     NULLIF(estimate, 0) AS nonzero_estimate -- наоборот всмето 0 подставляет нулл
-- FROM p14_dql.tickets

-- SELECT ticket_id,
--     CASE -- отсортироваывает все значени япо группам, проверяет кажлую строчку
--         WHEN estimate IS NULL THEN 'Не оценена'
--         WHEN estimate = 0 THEN 'Бесплатно'
--         WHEN estimate >= 3000 THEN 'Дорого'
--         ELSE 'Обычная'
--     END AS price_group
-- FROM p14_dql.tickets
-- ORDER BY ticket_id;

-- SELECT ticket_id, estimate
-- FROM p14_dql.tickets
-- ORDER BY estimate DESC NULLS LAST, ticket_id --DESC/ASC по убыванию и возрастанию
-- LIMIT 3 OFFSET 1; -- limit ограничевамем кол-во сторк/offset - скольок сток пропускаем от начала

-- SELECT * FROM p14_dql.tickets;

-- САМОСТОЯТЕЛЬНАЯ РАБОТА

-- SELECT ticket_id
-- FROM p14_dql.tickets
-- WHERE status = 'open' AND estimate IS NULL;

-- SELECT DISTINCT status
-- FROM p14_dql.tickets
-- ORDER BY status;

-- SELECT ticket_id
-- FROM p14_dql.tickets
-- WHERE contact IS NOT NULL AND priority = 3;

-- SELECT ticket_id, title, estimate
-- FROM p14_dql.tickets
-- WHERE estimate IS NOT NULL
-- ORDER BY estimate, ticket_id
-- LIMIT 2

-- SELECT ticket_id, CASE priority WHEN 3 THEN 'высокий' WHEN 2 THEN 'средний' WHEN 1 THEN 'низкий' END AS priority_level FROM p14_dql.tickets ORDER BY ticket_id;

-- CREATE SCHEMA IF NOT EXISTS p15_agg;

-- CREATE TABLE p15_agg.agents (
--     agent_id integer PRIMARY KEY,
--     agent_name text NOT NULL
-- );

-- CREATE TABLE p15_agg.tickets (
--     ticket_id integer PRIMARY KEY,
--     agent_id integer REFERENCES p15_agg.agents(agent_id),
--     status text NOT NULL,
--     cost numeric(10, 2)
-- );

-- CREATE TABLE p15_agg.ticket_parts (
--     part_id integer NOT NULL,
--     ticket_id integer REFERENCES p15_agg.tickets(ticket_id),
--     part_cost numeric(10, 2),
--     PRIMARY KEY (part_id, ticket_id)  -- составной ключ, т.к. part_id=1 повторяется
-- );

-- INSERT INTO p15_agg.agents VALUES
-- (1, 'Анна'), (2, 'Борис'), (3, 'Вера'), (4, 'Дмитрий');

-- INSERT INTO p15_agg.tickets VALUES
-- (1, 1, 'closed', 5000), (2, 1, 'open', 1200),
-- (3, 2, 'closed', 2500), (4, 2, 'open', NULL),
-- (5, 3, 'closed', 0), (6, NULL, 'open', 800);

-- INSERT INTO p15_agg.ticket_parts VALUES
-- (1, 1, 1000), (1, 2, 500), (3, 1, 700), (5, 1, 0);

-- CREATE ROLE support_group NOLOGIN;
-- CREATE USER agent_petrov WITH PASSWORD 'password123';
-- GRANT support_group TO agent_petrov;

-- GRANT USAGE ON SCHEMA p15_agg TO support_group;
-- GRANT SELECT ON ALL TABLES IN SCHEMA p15_agg TO support_group;

-- GRANT INSERT, UPDATE ON p15_agg.tickets TO support_group;

-- SELECT
--     has_table_privilege('agent_petrov', 'p15_agg.tickets', 'UPDATE') AS can_update_tickets,
--     has_table_privilege('agent_petrov', 'p15_agg.ticket_parts', 'DELETE') AS can_delete_ticket_parts;


