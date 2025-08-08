SELECT category_name, COUNT(product_name) as product_quantity FROM products
INNER JOIN categories ON products.category_id = categories.category_id
GROUP BY categories.category_name;
