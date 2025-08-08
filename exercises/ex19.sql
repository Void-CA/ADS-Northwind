SELECT company_name, COUNT(*) as order_count FROM orders
INNER JOIN customers ON orders.customer_id = customers.customer_id
GROUP BY customers.company_name
ORDER BY order_count DESC
LIMIT 5;
