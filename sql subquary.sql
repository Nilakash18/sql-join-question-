.CREATE TABLE Departments (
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


--subquary (basic to advance) question  and updation the employees table also 
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    gender VARCHAR(10),
    age INT,
    city VARCHAR(50),
    designation VARCHAR(50),
    salary DECIMAL(10,2),
    bonus DECIMAL(10,2),
    experience INT,
    hire_date DATE,
    login_time TIME,
    logout_time TIME
);


INSERT INTO Employees VALUES
(101,'Arun','Male',30,'Bangalore','Software Engineer',70000,8000,6,'2021-06-20','08:45:00','17:30:00'),

(102,'Riya','Female',24,'Kolkata','HR Executive',45000,5000,2,'2022-01-15','09:15:00','18:20:00'),

(103,'Pooja','Female',29,'Mumbai','Financial Analyst',65000,7000,5,'2020-11-12','10:00:00','19:15:00'),

(104,'Karan','Male',26,'Delhi','Marketing Executive',50000,4000,3,'2023-03-10','09:30:00','18:45:00'),

(105,'Ankit','Male',35,'Pune','Sales Manager',72000,9000,10,'2019-08-05','08:30:00','17:40:00'),

(106,'Sonal','Female',28,'Hyderabad','Operations Executive',55000,6000,4,'2022-09-18','09:50:00','18:10:00'),

(107,'Deep','Male',27,'Chennai','Admin Officer',48000,3500,3,'2023-01-01','10:20:00','19:00:00'),

(108,'Nisha','Female',31,'Jaipur','Legal Advisor',60000,6500,7,'2021-04-22','09:05:00','18:00:00'),

(109,'Raj','Male',29,'Noida','Support Engineer',58000,5000,5,'2022-07-14','08:55:00','17:50:00'),

(110,'Ishita','Female',33,'Ahmedabad','Data Scientist',90000,12000,9,'2018-12-01','09:40:00','18:55:00');



SELECT * FROM Employees;

SELECT * FROM Employees;


--Easy (1–10)
--1.Find the employee with the highest salary.?
select emp_name,salary from Employees
where salary=(select max(salary) from Employees);




--Find the employee with the lowest salary.?

select emp_name,salary from Employees
where salary=(select min(salary) from Employees);




-- Find employees earning more than the average salary.?
select emp_name,salary from Employees
where salary>=(select avg(salary) from Employees);




-- Find employees earning less than the average salary.?

select emp_name,salary from Employees
where salary<=(select avg(salary) from Employees);


--Find the second-highest salary.?
select max(salary) from Employees
where salary<(select max(salary) from Employees);-- return except 90000

--Find employees who logged in earlier than the average login time.?

select emp_name,login_time from Employees
where login_time <(select avg(login_time) from Employees);


-- Find employees who logged out later than the average logout time.?
select emp_name,logout_time from Employees
where login_time >(select avg(logout_time) from Employees);




--Find employees earning more than Arun.?
select emp_name,salary from Employees
where salary> (select salary from Employees where emp_name='Arun') 



-- Find employees who logged in before Riya.?
select  emp_name ,login_time from Employees
where login_time <(select login_time from Employees where emp_name='Riya');



--Find employees who logged out after Ishita.?
select  emp_name ,logout_time from Employees
where logout_time >(select logout_time from Employees where emp_name='Ishita');



--Medium (11–20)
--Find employees whose salary equals the highest salary.?


select emp_name ,salary from Employees
where salary =(select max(salary) from Employees);

-- Find employees whose salary equals the lowest salary.?

select emp_name ,salary from Employees
where salary =(select min(salary) from Employees);


--Find employees who logged in at the earliest time.?
select emp_name ,login_time from Employees
where login_time =(select min(login_time) from Employees);

--Find employees who logged out at the latest time.?
select emp_name ,login_time from Employees
where login_time =(select max(login_time) from Employees);



--Find employees hired before the oldest(age) employee (earliest hire date).?
select emp_name ,age,hire_date from Employees 
where hire_date < ( (select hire_date from Employees)
	where age < (
        SELECT MAX(age)
        FROM Employees
    ));



-- Find employees whose login time is after the company average login time.?
select emp_name,login_time
from Employees
where login_time> (select avg(login_time) from Employees)
order by login_time;




-- Find employees whose logout time is before the company average logout time.?

select emp_name,logout_time
from Employees
where logout_time >(select avg(logout_time ) from Employees)
order by logout_time;



-- Find employees whose salary is between the average and maximum salary.?
select emp_name,salary
from Employees
where salary < (select max(salary) from Employees)
AND
 salary > (select avg(salary) from Employees);


-- Find employees who logged in exactly at the second-earliest login time.?

select emp_name ,min(login_time) as sec_min_time from Employees
where login_time=(select min(login_time) from Employees) 
group by emp_name 
order by sec_min_time 
limit 1
;

-- emp_name	login_time
-- A	08:00
-- B	08:15
-- C	08:15
-- D	08:30

--  query 111111111111returns only:

-- emp_name	sec_min_time
-- B	08:15

-- But the correct answer should be:

-- emp_name	login_time
-- B	08:15
-- C   08:15

-- quary2222222222 is ultimate correct

select emp_name ,min(login_time) as sec_min_time from Employees
where login_time>(select min(login_time) from Employees) 
or login_time=(select min(login_time) from Employees) 
group by emp_name 
order by sec_min_time 
limit 1
;



--Hard (21–30)
--Find all employees except the highest-paid employee.?

select emp_name,salary
from Employees 
where salary<(select max(salary) from Employees)
order by salary desc;

-- Find all employees except the lowest-paid employee.?

select emp_name,salary
from Employees 
where salary>(select min(salary) from Employees)
order by salary desc;




-- Find employees who logged in after the earliest login time.?

select emp_name,login_time 
from Employees
where login_time > (select min(login_time) from Employees )




-- Find employees who logged out before the latest logout time.?

select emp_name,logout_time 
from Employees 
where logout_time<(select max(logout_time ) from Employees)

--Find employees whose salary is greater than at least one employee.?
select emp_name,salary 
from Employees
where salary>(select min(salary)from Employees)
order by salary desc

-- Find employees who logged in earlier than all employees except the earliest one.?
select emp_name,login_time
from Employees
where login_time >(select min(login_time) from Employees)
order by login_time
-- Find employees whose salary is among the top 3 salaries.?
select emp_name,salary from Employees
order by salary desc 
limit 3
-- Find employees whose login time is among the first 3 earliest login times.?
select emp_name ,login_time 
from Employees
order by login_time
limit 3


-- Find employees hired after the employee with the lowest salary.?
SELECT emp_name, hire_date
FROM Employees
WHERE hire_date > (
    SELECT hire_date
    FROM Employees
    WHERE salary = (
        SELECT MIN(salary)
        FROM Employees
    )
);


