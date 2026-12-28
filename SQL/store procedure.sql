CREATE DATABASE sp_practice;
USE sp_practice;

-- ---------- TABLES ----------
CREATE TABLE departments (
    dept_id    INT PRIMARY KEY,
    dept_name  VARCHAR(30),
    location   VARCHAR(30)
);

CREATE TABLE employees (
    emp_id     INT AUTO_INCREMENT PRIMARY KEY,
    emp_name   VARCHAR(30),
    dept_id    INT NULL,
    salary     INT,
    hire_date  DATE
);

CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    holder     VARCHAR(30),
    balance    DECIMAL(12,2),
    CONSTRAINT chk_balance CHECK (balance >= 0)
);

CREATE TABLE txn_log (
    log_id    INT AUTO_INCREMENT PRIMARY KEY,
    from_acc  INT,
    to_acc    INT,
    amount    DECIMAL(12,2),
    txn_time  DATETIME DEFAULT CURRENT_TIMESTAMP,
    status    VARCHAR(20)
);

CREATE TABLE products (
    product_id   INT PRIMARY KEY,
    product_name VARCHAR(30),
    stock        INT
);

CREATE TABLE emp_bonus (
    emp_id     INT,
    bonus      DECIMAL(12,2),
    created_on DATE
);

-- ---------- DATA ----------
INSERT INTO departments VALUES
(1, 'HR',        'Kolkata'),
(2, 'IT',        'Bengaluru'),
(3, 'Finance',   'Mumbai'),
(4, 'Marketing', 'Delhi');

INSERT INTO employees (emp_id, emp_name, dept_id, salary, hire_date) VALUES
(1,  'Asha',  1,    90000, '2018-04-12'),
(2,  'Ravi',  2,    85000, '2019-07-01'),
(3,  'Meera', 2,    88000, '2020-01-15'),
(4,  'Karan', 3,    82000, '2017-11-23'),
(5,  'Sneha', 3,    60000, '2021-06-30'),
(6,  'Arjun', 2,    70000, '2022-02-14'),
(7,  'Priya', 1,    55000, '2023-03-09'),
(8,  'John',  NULL, 48000, '2024-08-19'),
(9,  'Divya', 4,    62000, '2021-09-05'),
(10, 'Rohit', 2,    45000, '2025-01-20');

INSERT INTO accounts VALUES
(101, 'Amit',   50000.00),
(102, 'Bina',   20000.00),
(103, 'Chirag',  5000.00);

INSERT INTO products VALUES
(1, 'Keyboard',  25),
(2, 'Mouse',     40),
(3, 'Monitor',   10);


delimiter //
create procedure getempviadept(IN dep_id INT)
begin
select emp_id, emp_name from employees where dept_id=dep_id;
select emp_id, emp_name from employees where dept_id=dep_id;
end //
delimiter ;

Call getempviadept(1);

-- Create GetHighEarners(min_salary) that lists employees earning at least that amount, highest first.

delimiter //
create procedure GetHighEarners(IN min_sal INT)
begin
select * from employees where salary >= min_sal order by salary DESC;
end //
delimiter ;

call GetHighEarners(20000);

-- Create GetEmployeesHiredBetween(start_date, end_date) that lists employees hired in that range.

-- Create GetDeptHeadcount(dept_id, OUT count), then call it and read the result with SELECT @cnt.
-- Create GetSalaryStats(dept_id, OUT min, OUT max, OUT avg) that returns all three values in one call.
-- Create ApplyBonus(INOUT amount, percent) that increases the amount by the percentage. SET @amt = 50000 with 10% should give 55000.

-- Create AddEmployee(name, dept_id, salary, OUT new_id) that inserts a row with today’s date as the hire date and returns the new emp_id.
-- Create GiveRaise(dept_id, percent) that raises salaries in that department and returns how many rows were updated.
-- Create RemoveDepartment(dept_id) that first sets its employees’ dept_id to NULL and then deletes the department.

-- Create GetGrade(emp_id, OUT grade) using IF/ELSEIF: A for salary of 80000 or more, B for 60000 or more, otherwise C, and ? if the employee isn’t found.
-- Create SalaryRevision(emp_id) using CASE: a 10% raise below 50000, 7% from 50000 to 79999, and 5% from 80000. Return the new salary and the percentage applied.
-- Create SumToN(n, OUT total) using a WHILE loop. For example, 10 should give 55.














