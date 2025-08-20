-- Active: 1755599654148@@127.0.0.1@3306@university
CREATE DATABASE IF NOT EXISTS University

SHOW DATABASES

USE University

CREATE TABLE if NOT EXISTS Department (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
)

INSERT INTO
    department (name)
VALUES ("Informatika"),
    ("Matematik ta'lim")

SELECT * FROM department

CREATE TABLE if NOT EXISTS City (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
)

INSERT INTO
    city (name)
VALUES ("Andijon"),
    ("Buxoro"),
    ("Farg‘ona"),
    ("Jizzax"),
    ("Namangan"),
    ("Navoiy"),
    ("Qashqadaryo"),
    ("Samarqand"),
    ("Sirdaryo"),
    ("Surxondaryo"),
    ("Toshkent"),
    ("Xorazm")

SELECT * FROM city

CREATE TABLE IF NOT EXISTS Course_Group (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department_id INT,
    CONSTRAINT fk_dep FOREIGN KEY (department_id) REFERENCES department (id)
);

INSERT INTO
    Course_Group (name, department_id)
VALUES ("Web Dasturlash", 2),
    ("Mobil Dasturlash", 1),
    ("Tizimlar arxitekturasi", 2);

SELECT * FROM course_group

DROP TABLE Course_Group


CREATE TABLE IF NOT EXISTS Student (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    city_id INT,
    course_group_id INT,
    CONSTRAINT c_dev FOREIGN KEY (`city_id`) REFERENCES city (id),
    CONSTRAINT cg_id FOREIGN KEY (`course_group_id`) REFERENCES course_group (id)
)

INSERT INTO
    student (
        name,
        city_id,
        course_group_id
    )
VALUES ("Anvar", 11, 1),
("Shodibek",8,1),
("Xursand",5,3),
("laziz",2,2),
("Ezoza",1,2),
("Rizo",9,1),
("Afzal",5,1),
("Shox",4,3),
("Doni",6,2),
("Soli",7,1)

SELECT * FROM student

DROP TABLE student

SELECT * FROM student WHERE name LIKE "A%"

SELECT * FROM student WHERE city_id = (SELECT id FROM city WHERE name = "Samarqand")