--question
'''
Categorize employees as Low, Medium, or High earners using CASE.
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    salary NUMERIC(10,2)
);
INSERT INTO employees
(employee_id, employee_name, department, salary)
VALUES
(101, 'Arun Kumar', 'IT', 25000),
(102, 'Priya Sharma', 'HR', 45000),
(103, 'Karthik Raj', 'Finance', 65000),
(104, 'Divya Lakshmi', 'IT', 85000),
(105, 'Ramesh Babu', 'Sales', 120000),
(106, 'Meena Devi', 'HR', 35000),
(107, 'Vijay Anand', 'IT', 55000),
(108, 'Sneha Reddy', 'Finance', 95000),
(109, 'Rahul Verma', 'Sales', 18000),
(110, 'Anitha Mary', 'IT', 150000),
(111, 'Suresh Kumar', 'Finance', 75000),
(112, 'Nisha Priya', 'HR', 110000);
'''

--solution

select employee_id, employee_name, salary,
case
	when salary < 40000 then 'Low'
    when salary between 40000 and 80000 then 'Medium'
    when salary > 80000 then 'High'
    else 'NA'
end as salary_category from employees
