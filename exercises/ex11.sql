SELECT shippers.company_name, orders.order_id FROM orders
INNER JOIN shippers ON shippers.shipper_id = orders.ship_via
WHERE shipper_id = 1;