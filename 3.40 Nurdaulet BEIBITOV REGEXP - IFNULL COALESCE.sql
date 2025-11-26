SELECT emp_no, first_name, hire_date,
IF(YEAR(CURDATE()) - YEAR(hire_date) > 30, 'Veteran Empolyee', 'New Employee') AS status
FROM employees;

SELECT emp_no, first_name, birth_date,
IF(YEAR(CURDATE()) - YEAR(birth_date) > 63, 'Пенсионер', 'Активный сотрудник') AS 'Возрост'
FROM employees;

SELECT emp_no, first_name, birth_date,
CASE
WHEN YEAR (CURDATE()) - YEAR(birth_date) > 50 THEN 'Старший'
WHEN YEAR (CURDATE()) - YEAR(birth_date) >=30 AND YEAR(CURDATE()) - YEAR(birth_date) <=50 THEN 'Средний'
ELSE 'Младший'
END AS 'Возраст'
FROM employees;

SELECT * FROM employees
WHERE first_name REGEXP '^A|B'; 

SELECT first_name, department_id, salary,
IFNULL(salary, 'Unknown') As new_salary FROM employees;

SELECT first_name, department_id, salary, default_salary,
COALESCE(salary, default_salary, 25000) AS new_salary FROM employees;
