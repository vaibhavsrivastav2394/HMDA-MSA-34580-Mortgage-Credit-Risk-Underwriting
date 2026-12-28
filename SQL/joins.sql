CREATE DATABASE join_practice;
USE join_practice;

-- ---------- TABLES ----------
CREATE TABLE departments (
    dept_id    INT PRIMARY KEY,
    dept_name  VARCHAR(30),
    location   VARCHAR(30)
);

CREATE TABLE employees (
    emp_id     INT PRIMARY KEY,
    emp_name   VARCHAR(30),
    dept_id    INT NULL,          
    manager_id INT NULL,          
    salary     INT
);

CREATE TABLE projects (
    project_id   INT PRIMARY KEY,
    project_name VARCHAR(40),
    dept_id      INT NULL         
    );

CREATE TABLE customers (
    customer_id   INT PRIMARY KEY,
    customer_name VARCHAR(30),
    city          VARCHAR(30)
);

CREATE TABLE orders (
    order_id     INT PRIMARY KEY,
    customer_id  INT NULL,        -- NULL = guest checkout
    order_date   DATE,
    amount       INT
);

CREATE TABLE sizes   (size_name  VARCHAR(5));
CREATE TABLE colors  (color_name VARCHAR(10));
CREATE TABLE products(product_name VARCHAR(20));

-- ---------- DATA ----------
INSERT INTO departments VALUES
(1, 'HR',        'Kolkata'),
(2, 'IT',        'Bengaluru'),
(3, 'Finance',   'Mumbai'),
(4, 'Marketing', 'Delhi'),      -- no employees
(5, 'Legal',     'Chennai');    -- no employees

INSERT INTO employees VALUES
(1,  'Asha',  1,    NULL, 90000),
(2,  'Ravi',  2,    1,    85000),
(3,  'Meera', 2,    2,    88000),   -- earns more than manager Ravi
(4,  'Karan', 3,    1,    82000),
(5,  'Sneha', 3,    4,    60000),
(6,  'Arjun', 2,    2,    70000),
(7,  'Priya', 1,    1,    55000),
(8,  'John',  NULL, 2,    50000),   -- no department
(9,  'Divya', NULL, 4,    84000),   -- no department, earns more than manager Karan
(10, 'Rohit', 2,    3,    45000);

INSERT INTO projects VALUES
(101, 'Payroll Revamp',  1),
(102, 'Website Rebuild', 2),
(103, 'Cloud Migration', 2),
(104, 'Audit 2026',      3),
(105, 'Brand Campaign',  4),
(106, 'Research Pilot',  NULL);     -- no department

INSERT INTO customers VALUES
(1, 'Amit',   'Kolkata'),
(2, 'Bina',   'Delhi'),
(3, 'Chirag', 'Mumbai'),
(4, 'Deepa',  'Pune'),          -- no orders
(5, 'Esha',   'Jaipur');        -- no orders

INSERT INTO orders VALUES
(1001, 1,    '2026-01-10', 1200),
(1002, 1,    '2026-02-05',  800),
(1003, 2,    '2026-02-14',  450),
(1004, 3,    '2026-03-01', 2000),
(1005, NULL, '2026-03-09',  300),   -- guest order
(1006, 3,    '2026-03-20',  650),
(1007, NULL, '2026-04-02',  150);   -- guest order

INSERT INTO sizes    VALUES ('S'), ('M'), ('L'), ('XL');
INSERT INTO colors   VALUES ('Red'), ('Blue'), ('Black');
INSERT INTO products VALUES ('T-Shirt'), ('Hoodie'), ('Cap');

LEFT JOIN

1. List every employee with their department name. Employees without a department must still appear.
2. Find the customers who have never placed an order.
3. For each customer, show the number of orders and total amount spent (0 if none).


RIGHT JOIN

1. List every department with its employee names, including departments that have no employees.
2. Using a RIGHT JOIN, find the departments that have no employees.
3. Using departments on the left and projects on the right, list every project with its department name. Which project has no department?

FULL OUTER JOIN

(MySQL has no FULL JOIN, so use LEFT JOIN ... UNION ... RIGHT JOIN.)

1. Show all employees and all departments together, matched where possible.
2. Show only the unmatched rows: employees with no department and departments with no employees.
3. Combine customers and orders fully. Show “Guest” for orders without a customer and “No orders” for customers without orders.

SELF JOIN

1. Show each employee next to their manager’s name. Show “No Manager” for the top boss.
2. Find the employees who earn more than their own manager.
3. List pairs of employees who report to the same manager, with no duplicate or mirrored pairs.

NATURAL JOIN

1. Show employee names with their department names.
2. Show each department name with its project names.
3. Count the employees in every department, including those with zero (use NATURAL LEFT JOIN). Then rewrite it with USING (dept_id) and explain why that is safer.

CROSS JOIN

1. Generate every size and color combination (should be 12 rows).
2. Generate every product, size and color combination, and say how many rows result.
3. For each employee, list the departments they do not belong to.


