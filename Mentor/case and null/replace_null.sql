--question
'''
Replace NULL values in a column with the column’s average using COALESCE.

CREATE TABLE employee_salaries (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    salary NUMERIC(10,2)
);
INSERT INTO employee_salaries
(employee_id, employee_name, department, salary)
VALUES
(101, 'Arun', 'IT', 60000),
(102, 'Priya', 'HR', 45000),
(103, 'Karthik', 'Finance', NULL),
(104, 'Divya', 'IT', 75000),
(105, 'Ramesh', 'Sales', NULL),
(106, 'Meena', 'HR', 55000),
(107, 'Vijay', 'IT', NULL),
(108, 'Sneha', 'Finance', 80000),
(109, 'Rahul', 'Sales', 40000),
(110, 'Anitha', 'IT', 90000),
(111, 'Suresh', 'Finance', NULL),
(112, 'Nisha', 'HR', 50000);

'''

--solution


select employee_id, employee_name, salary,
case
	when salary is not null then salary
    when salary is null then ( select avg(salary) from employee_salaries )
    else -1
end as updated_salary from employee_salaries;


select employee_id, employee_name, salary,
coalesce(salary, ( select avg(salary) from employee_salaries ))
as updated_salary from employee_salaries;
