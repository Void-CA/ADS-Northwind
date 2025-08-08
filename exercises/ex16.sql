SELECT customers.company_name, SUM(order_details.quantity * order_details.unit_price) as total_sales FROM customers
INNER JOIN orders ON customers.customer_id = orders.customer_id
INNER JOIN order_details ON orders.order_id = order_details.order_id
INNER JOIN products ON order_details.product_id = products.product_id
GROUP BY customers.company_name
ORDER BY total_sales DESC;