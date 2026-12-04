--question
'''
Count the number of NULLs in each column of a table.
CREATE TABLE employee_details (
    employee_id INT,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    salary NUMERIC(10,2),
    email VARCHAR(150),
    joining_date DATE
);
INSERT INTO employee_details
(employee_id, employee_name, department, salary, email, joining_date)
VALUES
(101, 'Arun', 'IT', 65000, 'arun@gmail.com', '2022-01-10'),
(102, 'Priya', 'HR', 55000, NULL, '2021-03-15'),
(103, 'Karthik', NULL, 75000, 'karthik@gmail.com', '2020-06-20'),
(104, 'Divya', 'IT', NULL, 'divya@gmail.com', '2022-07-01'),
(105, 'Ramesh', 'Sales', 80000, NULL, NULL),
(106, 'Meena', NULL, 60000, 'meena@gmail.com', '2019-04-25'),
(107, 'Vijay', 'IT', NULL, NULL, '2023-02-10'),
(108, NULL, 'Finance', 72000, 'sneha@gmail.com', NULL),
(109, 'Rahul', 'Sales', 45000, NULL, '2024-01-15'),
(110, 'Anitha', NULL, NULL, 'anitha@gmail.com', '2020-08-18'),
(111, NULL, 'Finance', 95000, NULL, '2012-05-10'),
(112, 'Nisha', 'HR', NULL, NULL, NULL);
'''

--solution

select
sum(
  	case
  		when employee_id is null then 1
  		else 0 
end) as employee_id_null_count,
sum(
  	case
  		when employee_name is null then 1
  		else 0 
end) as employee_name_null_count,
sum(
  	case
  		when department is null then 1
  		else 0 
end) as department_null_count,
sum(
  	case
  		when salary is null then 1
  		else 0 
end) as salary_null_count,
sum(
  	case
  		when email is null then 1
  		else 0 
end) as email_null_count,
sum(
  	case
  		when joining_date is null then 1
  		else 0 
end) as joining_date_null_count
from employee_details
