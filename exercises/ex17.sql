SELECT category_name, AVG(order_details.unit_price) as avg_product_price FROM categories
INNER JOIN products ON categories.category_id = products.category_id
INNER JOIN order_details ON products.product_id = order_details.product_id
GROUP BY category_name;