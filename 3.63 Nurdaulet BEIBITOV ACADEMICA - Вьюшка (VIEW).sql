#1. Создание простого View: Напишите SQL-запрос для создания представления (View), которое отображает имена и фамилии всех сотрудников.
CREATE VIEW empl AS
SELECT first_name, last_name FROM employees;

SELECT * FROM empl;

#2. View с JOIN: Создайте представление, которое объединяет таблицы employees и salaries, показывая идентификатор сотрудника, его имя, фамилию и текущую зарплату. 
CREATE VIEW salary_employees AS
SELECT e.emp_no, e.first_name, e.last_name, s.salary
FROM employees e
JOIN salaries s
ON s.emp_no=e.emp_no
WHERE s.to_date='9999-01-01';

SELECT * FROM salary_employees;

#3. View для агрегированных данных: Создайте представление, которое показывает среднюю зарплату по каждому отделу.
CREATE VIEW avg_salary_depе AS
SELECT d.dept_no, AVG(s.salary)
FROM dept_emp d
JOIN salaries s   
ON d.emp_no=s.emp_no
GROUP BY d.dept_no
ORDER BY d.dept_no;

SELECT * FROM avg_salary_depе;

#4. Комбинированный View с JOIN и WHERE: Создайте представление, которое отображает информацию о сотрудниках, работающих в отделе 'Sales' 
CREATE VIEW sales_emp AS 
SELECT e.emp_no, e.first_name, e.last_name, dp.dept_name FROM employees e
JOIN dept_emp d
ON d.emp_no = e.emp_no
JOIN departments dp
ON dp.dept_no = d.dept_no
WHERE dp.dept_name = 'Sales';

SELECT * FROM sales_emp;
