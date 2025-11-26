SELECT * FROM employees
WHERE hire_date > '2000-01-01';

CREATE INDEX idx_hire_date
ON employees (hire_date);

#до 0.125 sec
#после 0.015 sec

SELECT * FROM employees
WHERE first_name = 'Georgi' AND last_name = 'Facello';
 
CREATE INDEX idx_name
ON employees(first_name, last_name);
 
 #до 0.172 sec
 #после 0.015 sec