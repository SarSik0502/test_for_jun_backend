Запросы из пункта 2

2.1. Получить сумму заказанных товаров по каждому клиенту
SELECT
    c.name AS client_name,
    SUM(oi.quantity * p.price) AS total_sum
FROM clients c
JOIN orders o       ON o.client_id = c.id
JOIN order_items oi ON oi.order_id = o.id
JOIN products p     ON p.id = oi.product_id
GROUP BY c.name
ORDER BY c.name;

2.2. Количество дочерних категорий первого уровня для каждой категории
SELECT
    parent.id   AS category_id,
    parent.name AS category_name,
    COUNT(child.id) AS children_count
FROM categories AS parent
LEFT JOIN categories AS child
       ON child.parent_id = parent.id
GROUP BY parent.id, parent.name
ORDER BY parent.id;
