#1. Найдите всех сотрудников, которые работали как минимум в 2 департаментах. Вывести их имя и фамилию. Показать записи в порядке возрастания.
SELECT first_name, last_name FROM employees
WHERE emp_no IN (
SELECT emp_no
FROM dept_emp
GROUP BY emp_no
HAVING COUNT(dept_no) >=2
ORDER BY COUNT(dept_no) ASC);
 	
#2. Вывести имя, фамилию и зарплату самого высокооплачиваемого сотрудника.    
SELECT e.first_name, e.last_name, s.salary
FROM employees e
JOIN salaries s
ON e.emp_no = s.emp_no
WHERE s.salary =
(SELECT MAX(salary) FROM salaries);

#3. Создайте запрос, который выбирает названия всех отделов, в которых работает более 100 сотрудников.
SELECT dept_name FROM departments
WHERE dept_no IN (
SELECT dept_no 
FROM dept_emp
GROUP BY dept_no
HAVING COUNT(emp_no)>100); 

#4. Напишите запрос, который находит имена и фамилии всех сотрудников, которые никогда не были менеджерами.
SELECT first_name, last_name FROM employees
WHERE emp_no NOT IN (
SELECT emp_no FROM dept_manager);

#5. Создайте запрос, который для каждого отдела выводит сотрудников, получающих наибольшую зарплату в этом отделе.
SELECT e.first_name, e.last_name, e.emp_no, d.dept_no, s.salary
FROM dept_emp d
JOIN employees e
ON d.emp_no = e.emp_no
JOIN salaries s
ON e.emp_no = s.emp_no 
WHERE (d.dept_no, s.salary) IN (
SELECT d.dept_no, MAX(s.salary)
FROM dept_emp d
JOIN salaries s
ON d.emp_no = s.emp_no
GROUP BY dept_no)
ORDER BY dept_no;

#6. Напишите запрос, который выбирает названия отделов, где средняя зарплата выше общей средней зарплаты по компании.
SELECT d.dept_name, AVG(salary)
FROM departments d 
JOIN dept_emp de
ON d.dept_no = de.dept_no
JOIN salaries s
ON  de.emp_no = s.emp_no
GROUP BY dept_name
HAVING AVG(s.salary) > (
SELECT AVG(salary) FROM salaries);




		