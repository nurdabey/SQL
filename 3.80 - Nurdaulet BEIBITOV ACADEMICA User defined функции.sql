#1. Создать процедуру, в которой мы получаем на вход два параметра p_salary, p_dept и на выходе получим:

- Список сотрудников (emp_no, first_name, gender), у которых средняя зарплата больше p_salary и которые когда-то работали в департаменте p_dept.

DELIMITER $$
CREATE PROCEDURE GetEmpBySalDep(IN p_salary INT, p_dept VARCHAR(7))
BEGIN
SELECT e.emp_no, e.first_name, e.gender
FROM employees e
JOIN dept_emp d ON d.emp_no = e.emp_no
JOIN salaries s ON s.emp_no = e.emp_no
WHERE d.dept_no = p_dept
GROUP BY e.emp_no
HAVING AVG(s.salary) > p_salary;
END $$
DELIMITER ; 

CALL GetEmpBySalDep(100000, 'd001');


#2. Создать функцию, которая получает на вход f_name и выдает максимальную зарплату среди сотрудников с именем f_name.

DELIMITER $$

CREATE FUNCTION SalaryByName(f_name VARCHAR(20)) RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
DECLARE max_salary INT;
SELECT MAX(s.salary) INTO max_salary
FROM employees e
JOIN salaries s ON s.emp_no = e.emp_no
WHERE e.first_name = f_name;
RETURN max_salary;
END $$

DELIMITER ;

SELECT SalaryByName('Georgi');


#WORLD
#1. Посчитайте количество городов в каждой стране, где IndepYear = 1991 (Independence Year)
SELECT ct.Name, COUNT(c.Name)
FROM country ct
JOIN city c ON ct.Code = c.CountryCode
WHERE ct.IndepYear = 1991
GROUP BY ct.Name
ORDER BY COUNT(c.Name) DESC;

#2. Узнайте, какая численность населения и средняя продолжительность жизни людей в Аргентине (ARG).
SELECT population, LifeExpectancy, name
FROM country 
WHERE code = 'ARG';

#3. В какой стране самая высокая продолжительность жизни?
SELECT ct.Name, COUNT(c.Name)
FROM country ct
JOIN city c ON ct.Code = c.CountryCode
WHERE ct.IndepYear = 1991
GROUP BY ct.Name
ORDER BY COUNT(c.Name) DESC;

#4. Перечислите все языки, на которых говорят в регионе «Southeast Asia».
SELECT DISTINCT cl.language
FROM countrylanguage cl
JOIN country c ON c.code = cl.countrycode
WHERE c.region = 'Southeast Asia';

#5. Посчитайте сумму SurfaceArea для каждого континента.
SELECT continent, SUM(surfacearea)
FROM country
GROUP BY continent
ORDER BY SUM(surfacearea) DESC;

