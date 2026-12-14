# p18_practice — база магазина

Практика PostgreSQL (14.12): схема `p18_practice`, таблицы `customers`, `products`, `orders`, `order_items`, DQL, агрегаты, DCL.

## Таблицы

| Таблица | Столбцы |
|---|---|
| `customers` | `customer_id PK`, `name`, `city`, `email` |
| `products` | `product_id PK`, `title`, `category`, `list_price` |
| `orders` | `order_id PK`, `customer_id FK`, `order_date`, `status` |
| `order_items` | `order_id FK`, `product_id FK`, `quantity`, `sale_price`, PK `(order_id, product_id)` |

## Блок 1. DQL

1.1. Аксессуары 1000–3000 (`BETWEEN`).
1.2. Москва/СПб + `ILIKE '%а%'`.
1.3. Без email (`IS NULL`, `COALESCE`).
1.4. `CASE`: >=15000 Дорогой, >=3000 Средний, иначе Бюджетный.
1.5. `ORDER BY list_price DESC, product_id LIMIT 2 OFFSET 2`.

## Блок 2. Агрегаты

2.1. `COUNT(*)`, `COUNT(DISTINCT)`, `MIN/MAX(order_date)`.
2.2. `SUM(quantity * sale_price)` по `paid`.
2.3. `HAVING COUNT(order_id) >= 2`.
2.4. `LEFT JOIN` + `SUM(CASE WHEN paid ...)`.

## Блок 3. DCL

3.1. Роли `p18_analyst`, `p18_manager`; `USAGE`, `SELECT`; `INSERT/UPDATE` менеджеру на `orders` и `order_items`.
3.2. Проверка через `BEGIN; SET LOCAL ROLE; ROLLBACK;`.
3.3. `REVOKE UPDATE ON orders FROM p18_manager`.

## Матрица доступа

| Роль / объект | SELECT | INSERT | UPDATE | DELETE |
|---|---|---|---|---|
| Аналитик / orders | да | нет | нет | нет |
| Менеджер / orders (до) | да | да | да | нет |
| Менеджер / products | да | нет | нет | нет |
| Менеджер / orders (после) | да | да | нет | нет |