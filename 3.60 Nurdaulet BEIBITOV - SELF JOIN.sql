SELECT gender, COUNT(emp_no) AS count
FROM employees
GROUP BY gender 
ORDER BY count DESC;

SELECT title, ROUND(AVG(salary), 2) AS avg_salary
FROM titles t
JOIN salaries s ON s.emp_no = t.emp_no
GROUP BY t.title 
ORDER BY avg_salary DESC;

SELECT MONTH(hire_date), COUNT(emp_no)
FROM employees
GROUP BY MONTH(hire_date);

SELECT e.first_name, e.last_name, de.dept_name, t.title 
FROM employees e
JOIN dept_emp d ON d.emp_no = e.emp_no
JOIN departments de ON d.dept_no = de.dept_no
JOIN titles t ON t.emp_no = e.emp_no
WHERE t.to_date = '9999-01-01'; 

SELECT e1.first_name AS name1, e1.last_name, e2.first_name AS name2
FROM employees e1
JOIN employees e2
ON e1.last_name = e2.last_name
AND e1.emp_no != e2.emp_no;	
 