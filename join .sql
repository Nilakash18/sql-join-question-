CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);

INSERT INTO Departments VALUES
(101,'HR','Kolkata'),
(102,'IT','Bangalore'),
(103,'Finance','Mumbai'),
(104,'Marketing','Delhi'),
(105,'Sales','Pune'),
(106,'Operations','Hyderabad'),
(107,'Admin','Chennai'),
(108,'Legal','Jaipur'),
(109,'Support','Noida'),
(110,'R&D','Ahmedabad');
SELECT * FROM Departments;

CREATE TABLE Managers (
    manager_id INT PRIMARY KEY,
    manager_name VARCHAR(50),
    dept_id INT,
    experience INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

INSERT INTO Managers VALUES
(201,'Amit Sharma',102,12),
(202,'Priya Das',101,10),
(203,'Rahul Singh',103,15),
(204,'Sneha Roy',104,8),
(205,'Vikas Patel',105,14),
(206,'Anjali Gupta',106,9),
(207,'Rohit Sen',107,11),
(208,'Neha Jain',108,13),
(209,'Arjun Bose',109,7),
(210,'Meera Nair',110,16);


SELECT * FROM Managers;


CREATE TABLE Projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(50),
    budget DECIMAL(12,2),
    dept_id INT,
    manager_id INT,
    start_date DATE,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id),
    FOREIGN KEY (manager_id) REFERENCES Managers(manager_id)
);

INSERT INTO Projects VALUES
(301,'ERP System',500000,102,201,'2024-01-10'),
(302,'Recruitment Portal',150000,101,202,'2024-02-15'),
(303,'Finance Dashboard',300000,103,203,'2024-03-01'),
(304,'Marketing Campaign',250000,104,204,'2024-04-20'),
(305,'Sales Tracker',220000,105,205,'2024-05-05'),
(306,'Warehouse Automation',450000,106,206,'2024-06-18'),
(307,'Office Management',180000,107,207,'2024-07-10'),
(308,'Legal Compliance',275000,108,208,'2024-08-01'),
(309,'Customer Support App',350000,109,209,'2024-09-15'),
(310,'AI Research',800000,110,210,'2024-10-10');

SELECT * FROM Projects;


CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    gender VARCHAR(10),
    salary DECIMAL(10,2),
    hire_date DATE,
    dept_id INT,
    manager_id INT,
    project_id INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id),
    FOREIGN KEY (manager_id) REFERENCES Managers(manager_id),
    FOREIGN KEY (project_id) REFERENCES Projects(project_id)
);

INSERT INTO Employees VALUES
(401,'Riya','Female',45000,'2022-01-15',101,202,302),
(402,'Arun','Male',70000,'2021-06-20',102,201,301),
(403,'Pooja','Female',65000,'2020-11-12',103,203,303),
(404,'Karan','Male',50000,'2023-03-10',104,204,304),
(405,'Ankit','Male',72000,'2019-08-05',105,205,305),
(406,'Sonal','Female',55000,'2022-09-18',106,206,306),
(407,'Deep','Male',48000,'2023-01-01',107,207,307),
(408,'Nisha','Female',60000,'2021-04-22',108,208,308),
(409,'Raj','Male',58000,'2022-07-14',109,209,309),
(410,'Ishita','Female',90000,'2018-12-01',110,210,310);

SELECT * FROM Emp
SELECT * FROM Departments;
SELECT * FROM Employees;
SELECT * FROM Projects;

-- Advanced SQL Questions You Can Practice
--1.Show employee name, department name, manager name, and project name?
select 
from 

-- Find the highest-paid employee in each department.?


CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);

INSERT INTO Departments VALUES
(101,'HR','Kolkata'),
(102,'IT','Bangalore'),
(103,'Finance','Mumbai'),
(104,'Marketing','Delhi'),
(105,'Sales','Pune'),
(106,'Operations','Hyderabad'),
(107,'Admin','Chennai'),
(108,'Legal','Jaipur'),
(109,'Support','Noida'),
(110,'R&D','Ahmedabad');
SELECT * FROM Departments;

CREATE TABLE Managers (
    manager_id INT PRIMARY KEY,
    manager_name VARCHAR(50),
    dept_id INT,
    experience INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

INSERT INTO Managers VALUES
(201,'Amit Sharma',102,12),
(202,'Priya Das',101,10),
(203,'Rahul Singh',103,15),
(204,'Sneha Roy',104,8),
(205,'Vikas Patel',105,14),
(206,'Anjali Gupta',106,9),
(207,'Rohit Sen',107,11),
(208,'Neha Jain',108,13),
(209,'Arjun Bose',109,7),
(210,'Meera Nair',110,16);


SELECT * FROM Managers;


CREATE TABLE Projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(50),
    budget DECIMAL(12,2),
    dept_id INT,
    manager_id INT,
    start_date DATE,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id),
    FOREIGN KEY (manager_id) REFERENCES Managers(manager_id)
);

INSERT INTO Projects VALUES
(301,'ERP System',500000,102,201,'2024-01-10'),
(302,'Recruitment Portal',150000,101,202,'2024-02-15'),
(303,'Finance Dashboard',300000,103,203,'2024-03-01'),
(304,'Marketing Campaign',250000,104,204,'2024-04-20'),
(305,'Sales Tracker',220000,105,205,'2024-05-05'),
(306,'Warehouse Automation',450000,106,206,'2024-06-18'),
(307,'Office Management',180000,107,207,'2024-07-10'),
(308,'Legal Compliance',275000,108,208,'2024-08-01'),
(309,'Customer Support App',350000,109,209,'2024-09-15'),
(310,'AI Research',800000,110,210,'2024-10-10');

SELECT * FROM Projects;


CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    gender VARCHAR(10),
    salary DECIMAL(10,2),
    hire_date DATE,
    dept_id INT,
    manager_id INT,
    project_id INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id),
    FOREIGN KEY (manager_id) REFERENCES Managers(manager_id),
    FOREIGN KEY (project_id) REFERENCES Projects(project_id)
);

INSERT INTO Employees VALUES
(401,'Riya','Female',45000,'2022-01-15',101,202,302),
(402,'Arun','Male',70000,'2021-06-20',102,201,301),
(403,'Pooja','Female',65000,'2020-11-12',103,203,303),
(404,'Karan','Male',50000,'2023-03-10',104,204,304),
(405,'Ankit','Male',72000,'2019-08-05',105,205,305),
(406,'Sonal','Female',55000,'2022-09-18',106,206,306),
(407,'Deep','Male',48000,'2023-01-01',107,207,307),
(408,'Nisha','Female',60000,'2021-04-22',108,208,308),
(409,'Raj','Male',58000,'2022-07-14',109,209,309),
(410,'Ishita','Female',90000,'2018-12-01',110,210,310);

SELECT * FROM Managers;
SELECT * FROM Departments;
SELECT * FROM Employees;
SELECT * FROM Projects;

-- Advanced SQL Questions You Can Practice
--1.Show employee name, department name, manager name, and project name?
select e.emp_name,d.dept_name,m.manager_name,p.project_name
from Employees e 
join Departments d on e.dept_id=d.dept_id
join Managers m on  e.manager_id=m.manager_id
 join projects p on e.project_id=p.project_id;

-- 2.Find the highest-paid employee in each department.?

SELECT
    e.emp_name,
    d.dept_name,
    e.salary
FROM Employees e
JOIN Departments d
ON e.dept_id = d.dept_id
WHERE e.salary = (
    SELECT MAX(salary)
    FROM Employees
    WHERE dept_id = e.dept_id
);


- Easy JOIN Questions
-- 1. Show employee name and department name.

select e.emp_name,d.dept_name
from Employees e 
join Departments d on e.dept_id=d.dept_id

-- 2. Show employee name, salary, and department name.?

select e.emp_name,d.dept_name,e.salary
from Employees e 
join Departments d on e.dept_id=d.dept_id

-- 3. Show employee name, manager name, and salary.?

select e.emp_name,e.salary,m.manager_name
from Employees e 
join Managers m on e.manager_id = m.manager_id;


-- 4. Show employee name and project name.


select e.emp_name,p.project_name
from Employees e
join projects p on e.project_id=p.project_id 
-- 5. Show employee name, department name, and manager name.


select e.emp_name,d.dept_name,m.manager_name
from Employees e
join Departments d on e.dept_id=d.dept_id
join managers m on e.manager_id=m.manager_id 


-- Medium JOIN Questions
-- 7. Show all projects along with their department names.?

--all the project 
select p.project_name,d.dept_name
from Projects p 
left join Departments d on p.dept_id=d.dept_id


-- 8. Show all managers along with their department names.?
select m.manager_name,d.dept_name
from Managers m 
left join Departments d on m.manager_id=m.manager_id



-- 9. Show employee name, hire date, manager name, and project name.
select e.emp_name,e.hire_date,m.manager_name,p.project_name
from Employees e
join Managers m on e.manager_id=m.manager_id 
join Projects p on e.project_id= p.project_id


-- 10. Show the department name and the number of employees working in each department.
-- JOIN + WHERE
-- 11. Show employees working in the IT department.
select e.emp_name,d.dept_name
from Employees e
join Departments d on e.dept_id=d.dept_id
where dept_name='IT'


--  12. Show employees whose salary is greater than 60,000, along with their department names.?
select e.emp_name,e.salary,d.dept_name
from Employees e
join Departments d on e.dept_id=d.dept_id
where salary >60000;
-- 13. Show all employees managed by Amit Sharma.?

select e.emp_name,
from Employees e
join Managers m  on e.manager_id=m.manager_id
where manager_name

-- 14. Show employees working on the ERP System project.?

select e.emp_name,p.project_name
from Employees e 
join Projects p on e.project_id=p.project_id
where project_name ='ERP System';

-- 15. Show all projects whose budget is greater than 300000 along with their manager names.?

select p.project_name,p.budget,m.manager_name
from Projects p
left join Managers m on p.manager_id=m.manager_id
where budget>300000;

-- Multi-Table JOIN
-- 16. Show employee name, salary, department name, manager name, project name, and project budget.
select e.emp_name,e.salary,d.department_name,m.manager_name,o.project_name,p.budget
from Employees e
join Departments d on e.dept_id = d.dept_id
join Managers.m on e.manager_id=m.manager_id
join Projects.p on e.project_id=p.project_id 





