SELECT products.product_name, (order_details.quantity * order_details.unit_price) as sales FROM products
INNER JOIN order_details ON products.product_id = order_details.product_id;