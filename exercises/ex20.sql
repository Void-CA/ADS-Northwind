SELECT orders.order_id, customers.company_name, region.region_description,
    CASE
        WHEN orders.shipped_date IS NULL AND CURRENT_DATE > orders.required_date THEN 'Atrasado sin enviar'
        WHEN orders.shipped_date IS NULL THEN 'Pendiente'
        WHEN orders.shipped_date > orders.required_date THEN 'Enviado con retraso'
        ELSE 'Enviado a tiempo'
    END AS order_status  FROM orders
INNER JOIN customers ON orders.customer_id = customers.customer_id
INNER JOIN employees ON orders.employee_id = employees.employee_id
INNER JOIN employee_territories ON employees.employee_id = employee_territories.employee_id
INNER JOIN territories ON employee_territories.territory_id = territories.territory_id
INNER JOIN region ON territories.region_id = region.region_id;