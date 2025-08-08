SELECT product_name, category_name FROM products
INNER JOIN categories ON products.category_id = categories.category_id;