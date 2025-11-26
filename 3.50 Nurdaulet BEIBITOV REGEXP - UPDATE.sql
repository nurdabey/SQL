SELECT YEAR(hire_date), COUNT(emp_no) 
FROM employees
GROUP BY YEAR(hire_date);

SELECT dept_no, COUNT(emp_no) 
FROM dept_emp
GROUP BY dept_no;

SELECT birth_date, COUNT(emp_no)
FROM employees
WHERE birth_date !='1952-02-13'
GROUP BY birth_date
HAVING COUNT(emp_no) > 60
ORDER BY COUNT(emp_no) DESC
LIMIT 20;

SELECT first_name, COUNT(emp_no)
FROM employees
WHERE first_name LIKE 'A%'
GROUP BY first_name
HAVING COUNT(emp_no) > 250
ORDER BY COUNT(emp_no) DESC
LIMIT 10;

CREATE TABLE employees_2 AS
SELECT * FROM employees
WHERE first_name LIKE 'B%';

SELECT * FROM employees_2; 

DELETE FROM employees
WHERE first_name LIKE 'B%';

INSERT INTO employees
SELECT * FROM employees_2;

SELECT * FROM employees
WHERE first_name LIKE 'B%';

DELETE FROM employees_2;

DROP TABLE employees_2;


