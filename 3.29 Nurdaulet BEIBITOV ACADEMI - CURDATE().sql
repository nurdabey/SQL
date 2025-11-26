#Вывести всю информацию из таблицы employees
SELECT * FROM employees;

#Вывести всех мужчин из таблицы employees
SELECT * FROM employees
WHERE GENDER = 'M';

#Вывести всех сотрудников по имени Elvis
SELECT * FROM employees
WHERE first_name = 'Elvis';

#Вывести уникальные/различные названия должностей (поищите в базе данных, посмотрите в какой таблице хранится эта информация)
SELECT distinct title from titles;

#Вывести всех сотрудников, кто был трудоустроен в 2000 году (подсказка: столбец hire_date)
SELECT * FROM employees
WHERE YEAR (hire_date) = 2000;

#Вывести всех сотрудников, кому больше 60 лет на данный момент (т.е. используем Curdate)
SELECT *, YEAR (curdate())-YEAR(birth_date) AS age FROM employees
WHERE YEAR (curdate())-YEAR(birth_date)>=60;

#Вывести количество строк в таблице salaries
SELECT COUNT(*) FROM salaries;

# Вывести количество строк в таблице salaries, где зарплата > 100.000$
SELECT count(*) FROM SALARIES	
WHERE SALARY > 100000;