-- Приклад виконання практичного завдання з SQL.
-- Тема: SELECT, WHERE, ORDER BY, GROUP BY.

-- 1. Вивести всіх клієнтів з міста Kyiv.
SELECT
    customer_id,
    full_name,
    city,
    registered_at
FROM customers
WHERE city = 'Kyiv';


-- 2. Вивести товари з ціною більше 1000.
SELECT
    product_id,
    product_name,
    price
FROM products
WHERE price > 1000
ORDER BY price DESC;


-- 3. Порахувати кількість клієнтів у кожному місті.
SELECT
    city,
    COUNT(*) AS customer_count
FROM customers
GROUP BY city
ORDER BY customer_count DESC;


-- 4. Порахувати загальну суму кожного замовлення.
SELECT
    o.order_id,
    SUM(oi.quantity * oi.unit_price) AS order_total
FROM orders AS o
JOIN order_items AS oi
    ON oi.order_id = o.order_id
GROUP BY o.order_id
ORDER BY order_total DESC;
