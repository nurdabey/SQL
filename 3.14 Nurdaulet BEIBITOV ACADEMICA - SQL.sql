CREATE DATABASE family;
USE family;
CREATE TABLE family_members (
    member_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    status VARCHAR(20) NOT NULL,
    member_name VARCHAR(20) NOT NULL,
    birth_day DATE
);
SELECT * FROM family_members;
CREATE TABLE payments
(payment_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
good_name VARCHAR(10) NOT NULL,
amount DECIMAL (10,2) NOT NULL, 
date DATE NOT NULL);

CREATE TABLE family_friends
(friends_id INT NOT NULL PRIMARY KEY,
friend_name VARCHAR(20) NOT NULL,
member_name VARCHAR(20) NOT NULL,
friend_age INT);