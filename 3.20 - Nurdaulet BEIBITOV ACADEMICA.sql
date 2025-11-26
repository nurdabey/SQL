CREATE DATABASE University;
USE university;

CREATE TABLE Address 
(Id INT NOT NULL PRIMARY KEY auto_increment, 
Country VARCHAR(20) NOT NULL, 
County VARCHAR (20), 
City VARCHAR(20) NOT NULL, 
Street VARCHAR(20) NOT NULL, 
Number INT);

select * from address;

CREATE TABLE Person 
(Id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
First_name VARCHAR(20) NOT NULL,
Last_name VARCHAR(20) NOT NULL,
Phone_number VARCHAR(20),
Birth_date DATE NOT NULL,
Address_id INT,  -- бұл жол керек
FOREIGN KEY (Address_id) REFERENCES Address(Id)); 


select * from person;

CREATE TABLE Student
(Id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
Person_id INT NOT NULL,
Description VARCHAR(20),
foreign key (Person_id) references Person(Id));	
ALTER TABLE person ADD UNIQUE (phone_number);
select * from Student;

create table Teacher
(Id int not null primary key auto_increment,
Position varchar(20),
Person_id int not null,
foreign key (Person_id) references Person(Id));

Select * from Teacher;

create table Course
(Id INT NOT null primary key auto_increment,
Name varchar (20) not null,
Credits int,
Description varchar (20),
Teacher_Id int not null,
foreign key (Teacher_Id) references Teacher (Id));

select * from Course;

insert into Address (Country, City, Street, Number) values
('Kazakhstan', 'Astana', 'Sauran', 1), 
('Kazakhstan', 'Almaty', 'Medey', 2), 
('Turkey', 'Sakarya', 'Kemalpasa', 3),
('USA', 'LA', '5th avenue', 4),
('UK', 'London', 'Oxford', 5); 

insert into Person (First_name, Last_name, phone_number, birth_date, address_id) values
('Nurdaulet', 'BEIBITOV', '7716046566','2001-10-12', 1),
('Dimash', 'Kudaibergen', '7007007070','1994-05-24', 2),
('Suleimen', 'SULTAN', '5512827777','1494-11-6', 3),
('J', 'LO', '5555005050','1969-07-24', 4),
('Winston', 'Cheurchill', '9009009090','1965-01-24', 5);

insert into student (Person_id, description) values
(1, 'Bachelor'),
(2, 'Master'),
(3,'PHd');

insert into Teacher (position, Person_id) values
('Doctor', 4),
('Professor', 5);

insert into Course (Name, Credits, Description, Teacher_id) values
('Music', 4, 'Faculty', 4),
('Political sience', 6, 'Faculty', 5),
('Political History', 5, 'Faculty', 5);
