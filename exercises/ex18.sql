SELECT (employees.first_name || ' ' || employees.last_name) as employee_name, 
territories.territory_description FROM employees
INNER JOIN employee_territories ON employees.employee_id = employee_territories.employee_id
INNER JOIN territories ON employee_territories.territory_id = territories.territory_id;