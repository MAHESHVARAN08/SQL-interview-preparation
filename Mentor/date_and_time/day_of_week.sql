--question
'''
Find employees who joined on a weekend.
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    date_of_birth DATE,
    joining_date DATE,
    salary NUMERIC(10,2)
);
INSERT INTO employees
(employee_id, employee_name, department, date_of_birth, joining_date, salary)
VALUES
(101, 'Arun', 'IT', '1995-04-15', '2025-11-28', 65000),
(102, 'Priya', 'HR', '1998-08-22', '2025-11-29', 55000),
(103, 'Karthik', 'Finance', '1992-12-05', '2025-11-30', 75000),
(104, 'Divya', 'IT', '2000-02-10', '2025-12-01', 50000),
(105, 'Ramesh', 'Sales', '1989-11-30', '2025-12-02', 80000),
(106, 'Meena', 'HR', '1996-06-18', '2025-12-06', 60000),
(107, 'Vijay', 'IT', '1999-01-25', '2025-12-07', 48000),
(108, 'Sneha', 'Finance', '1994-09-12', '2025-12-08', 72000),
(109, 'Rahul', 'Sales', '2001-05-08', '2025-12-13', 45000),
(110, 'Anitha', 'IT', '1997-03-20', '2025-12-14', 68000),
(111, 'Suresh', 'Finance', '1985-07-14', '2025-12-15', 95000),
(112, 'Nisha', 'HR', '2002-10-02', '2025-12-20', 42000);
'''

--solution

with weekend as (select *, 
case
	when extract(dow from joining_date) in (0,6) then 'yes'
    else 'no'
end as joined_on_weekend
from employees)
select * from weekend
where joined_on_weekend = 'yes'
