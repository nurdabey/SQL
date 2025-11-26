#1. Создайте базу данных «final_project» (в MySQL, там же где мы работали с employees), а в ней таблицу «uk_bank» с такой же структурой как в CSV файле «UK-Bank-Customers.csv» в приложении. Это данные искусственного банка в Великобритании.

#2. Импортируйте CSV файл в таблицу uk_bank (проверьте все ли строки загрузились правильно).Прикрепите скриншот таблицы uk_bank с импортированными данными. 

CREATE TABLE uk_bank (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Gender VARCHAR(10),
    Age INT,
    Region VARCHAR(100),
    JobClassification VARCHAR(100),
    Date_Joined DATE,
    Balance DECIMAL(10,2)
);

SELECT * FROM uk_bank;