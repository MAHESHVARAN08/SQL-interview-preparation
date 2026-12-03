--question
'''
Extract the domain name from a list of email addresses.
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    email VARCHAR(150),
    department VARCHAR(50)
);
INSERT INTO employees
(employee_id, employee_name, email, department)
VALUES
(101, 'Arun', 'arun@gmail.com', 'IT'),
(102, 'Priya', 'priya@yahoo.com', 'HR'),
(103, 'Karthik', 'karthik@outlook.com', 'Finance'),
(104, 'Divya', 'divya@company.in', 'IT'),
(105, 'Ramesh', 'ramesh@gmail.com', 'Sales'),
(106, 'Meena', 'meena@protonmail.com', 'HR'),
(107, 'Vijay', 'vijay@amazon.in', 'IT'),
(108, 'Sneha', 'sneha@outlook.com', 'Finance'),
(109, 'Rahul', 'rahul@yahoo.com', 'Sales'),
(110, 'Anitha', 'anitha@company.in', 'IT'),
(111, 'Suresh', 'suresh@gmail.com', 'Finance'),
(112, 'Nisha', 'nisha@protonmail.com', 'HR');
'''

--solution
select * , substring(email,position('@' in email)+1) as domain from employees
