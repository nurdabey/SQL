#1. Найти всех женщин, у которых emp_no заканчивается на 7
select * from employees	
where gender = 'F' and emp_no like '%7';

#2. Вывести все emp_no сотрудников, кто не работал в департаменте d005 (таблица dept_emp)
select emp_no from dept_emp
where dept_no != 'doo5';

#3. Вывести все названия департаментов, где есть буквы ‘u’ и ‘o’
SELECT dept_name FROM departments
WHERE dept_name LIKE '%u%' AND dept_name LIKE '%o%';

#4. Вывести имена всех сотрудников, где есть либо ‘z’ либо ‘t’
SELECT first_name FROM employees
WHERE first_name LIKE '%Z%' OR first_name LIKE '%t%';

#5. Вывести все фамилии сотрудников, которые были наняты на работу между ‘1993-01-15’ и ‘1993-12-31’
SELECT last_name FROM employees
WHERE hire_date BETWEEN '1993-01-15' AND '1993-12-31';

#6. Получить список со всеми сотрудницами, чье имя Kellie
SELECT * FROM employees
WHERE first_name = 'Kellie' 
AND  gender = 'F';

#7. Получить список со всеми сотрудницами, чье имя Kellie или Aruna
SELECT * FROM employees
WHERE first_name IN ('Kellie', 'Aruna')  AND gender = 'F';

#8. Выбрать всю информацию из таблицы salaries где зарплаты между 66 000 и 70 000 долларов
SELECT * FROM salaries
WHERE salary BETWEEN 66000 and 70000
ORDER BY salary; 
