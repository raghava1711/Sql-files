create database company_db;
use company_db;
create table employee(
   employee_id int,
   name varchar(50),
   email varchar(50),
   department varchar(50),
   salary int,
   joining_date date);
   
insert into employee values (101, 'Aman', 'aman@gmail.com', 'IT', 4500, '2026-01-10'),
(102, 'Priya', 'priya@gmail.com', 'HR', 40000, '2026-02-15'),
(103, 'Rahul', 'rahul@gmail.com', 'Sales', 38000, '2026-03-12');

desc employee;
select * from employee;
select name from employee;
select name,salary from employee;
select email,name,department from employee;  


create table validated_employees(
   employee_id int primary key auto_increment,
   name varchar(50) not null,
   email varchar(50) unique ,
   department varchar(50) default 'General',
   salary int check (salary >= 0),
   joining_date date); 

INSERT INTO validated_employees
    (name, email, department, salary, joining_date)
VALUES
    ('Sneha', 'sneha@gmail.com', 'IT', 52000, '2026-04-10');   
    
    
INSERT INTO validated_employees
    (email, department, salary, joining_date)
VALUES
    ('kiran@gmail.com', 'Sales', 42000, '2026-04-12');    
    
    

INSERT INTO validated_employees
    (name, email, department, salary, joining_date)
VALUES
    ('Ravi', 'sneha@gmail.com', 'HR', 39000, '2026-04-14'); 
    
    
    
INSERT INTO validated_employees
    (name, email, salary, joining_date)
VALUES
    ('Meera', 'meera@gmail.com', 48000, '2026-04-16');
    
    
    
INSERT INTO validated_employees
    (name, email, department, salary, joining_date)
VALUES
    ('Arjun', 'arjun@gmail.com', 'Finance', -5000, '2026-04-18');    
    