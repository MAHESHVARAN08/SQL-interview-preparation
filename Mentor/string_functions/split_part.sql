--question
'''
Find duplicate records in a table and delete them, keeping only one.
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(150),
    department VARCHAR(50),
    salary NUMERIC(10,2)
);
INSERT INTO employees
(employee_id, full_name, department, salary)
VALUES
(101, 'Arun Kumar', 'IT', 65000),
(102, 'Priya Sharma', 'HR', 55000),
(103, 'Karthik Raj', 'Finance', 75000),
(104, 'Divya Lakshmi', 'IT', 50000),
(105, 'Ramesh Babu', 'Sales', 80000),
(106, 'Meena Devi', 'HR', 60000),
(107, 'Vijay Anand', 'IT', 48000),
(108, 'Sneha Reddy', 'Finance', 72000),
(109, 'Rahul Verma', 'Sales', 45000),
(110, 'Anitha Mary', 'IT', 68000),
(111, 'Suresh Kumar', 'Finance', 95000),
(112, 'Nisha Priya', 'HR', 42000);
'''

--solution
select * , split_part(full_name,' ',1) as first_name, split_part(full_name,' ',2) as last_name from employees
