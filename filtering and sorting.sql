create database company;

use company;

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Department VARCHAR(30),
    City VARCHAR(30),
    Salary INT,
    HireDate DATE
);

INSERT INTO Employees VALUES
(101, 'Rahul Mehta', 'Sales', 'Delhi', 55000, '2020-04-12'),
(102, 'Priya Sharma', 'HR', 'Mumbai', 62000, '2019-09-25'),
(103, 'Aman Singh', 'IT', 'Bengaluru', 72000, '2021-03-10'),
(104, 'Neha Patel', 'Sales', 'Delhi', 48000, '2022-01-14'),
(105, 'Karan Joshi', 'Marketing', 'Pune', 45000, '2018-07-22'),
(106, 'Divya Nair', 'IT', 'Chennai', 81000, '2019-12-11'),
(107, 'Raj Kumar', 'HR', 'Delhi', 60000, '2020-05-28'),
(108, 'Simran Kaur', 'Finance', 'Mumbai', 58000, '2021-08-03'),
(109, 'Arjun Reddy', 'IT', 'Hyderabad', 70000, '2022-02-18'),
(110, 'Anjali Das', 'Sales', 'Kolkata', 51000, '2023-01-15');

select * from employees;

-- Q1 =  Show employees working in either the ‘IT’ or ‘HR’ departments

SELECT *
FROM Employees
WHERE Department = 'IT'
   OR Department = 'HR';
   

-- Q2 = Retrieve employees whose department is in ‘Sales’, ‘IT’, or ‘Finance’.

select * from employees 
where department = 'sales'
or department = 'IT'
or department = 'Finance';

-- Q3 = Display employees whose salary is between ₹50,000 and ₹70,000.

SELECT * FROM Employees
WHERE Salary >= 50000
  AND Salary <= 70000;
  
-- Q4 =  List employees whose names start with the letter ‘A’.

select * from employees
where substring(empname,1,1) = 'A';

-- Q5 =  Find employees whose names contain the substring ‘an’.

SELECT *
FROM Employees
WHERE INSTR(EmpName, 'an') > 0;

-- Q6 = Show employees who are from ‘Delhi’ or ‘Mumbai’ and earn more than ₹55,000.

select * from employees 
where city = 'delhi'
or city = 'mumbai'
and salary > 55000;

-- Q7 =  Display all employees except those from the ‘HR’ department.

select * from employees
where department <> 'HR';

-- Q8 =  Get all employees hired between 2019 and 2022, ordered by HireDate (oldest first)

select * from employees 
where HireDate between '2019-01-01' and '2022-12-31'
order by HireDate asc;








