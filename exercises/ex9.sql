SELECT order_id, order_date, customers.company_name FROM orders
INNER JOIN customers ON orders.customer_id = customers.customer_id
WHERE order_date > '1998-05-01';
