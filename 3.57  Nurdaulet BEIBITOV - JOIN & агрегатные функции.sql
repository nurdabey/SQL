SELECT e.first_name, e.last_name, e.emp_no, e.hire_date, d.dept_no
FROM employees e
JOIN dept_manager d
ON e.emp_no = d.emp_no; 	

SELECT e.last_name, e.first_name, d.dept_no
FROM employees e
JOIN dept_manager d
ON e.emp_no = d.emp_no
WHERE e.last_name = 'Markovitch';

SELECT e.first_name, e.last_name, e.hire_date, t.title
FROM employees e
JOIN titles t
ON e.emp_no=t.emp_no
WHERE e.first_name LIKE 'M%' AND e.last_name LIKE '%H'; 	
#Буквы написаны на английском языке

CREATE TEMPORARY TABLE salaries_temp
SELECT emp_no, 	MIN(salary) AS min_salary, MAX(salary) AS max_salary
FROM salaries
GROUP BY emp_no;

SELECT * FROM salaries_temp;

SELECT e.emp_no, e.first_name, e.last_name, s.min_salary, s.max_salary
FROM employees e
JOIN salaries_temp s 
ON s.emp_no = e.emp_no;

