SELECT suppliers.company_name, products.product_name FROM products
INNER JOIN suppliers ON suppliers.supplier_id = products.supplier_id;