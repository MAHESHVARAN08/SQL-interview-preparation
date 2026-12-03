--question
'''
Find duplicate records in a table and delete them, keeping only one.
CREATE TABLE employee_records (
    record_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    email VARCHAR(150),
    department VARCHAR(50),
    salary NUMERIC(10,2)
);
INSERT INTO employee_records
(record_id, employee_name, email, department, salary)
VALUES
(1, 'Arun Kumar', 'arun@gmail.com', 'IT', 65000),
(2, 'Priya Sharma', 'priya@gmail.com', 'HR', 55000),
(3, 'Karthik Raj', 'karthik@gmail.com', 'Finance', 75000),
(4, 'Arun Kumar', 'arun@gmail.com', 'IT', 65000),
(5, 'Divya Lakshmi', 'divya@gmail.com', 'IT', 50000),
(6, 'Priya Sharma', 'priya@gmail.com', 'HR', 55000),
(7, 'Ramesh Babu', 'ramesh@gmail.com', 'Sales', 80000),
(8, 'Meena Devi', 'meena@gmail.com', 'HR', 60000),
(9, 'Karthik Raj', 'karthik@gmail.com', 'Finance', 75000),
(10, 'Vijay Anand', 'vijay@gmail.com', 'IT', 48000),
(11, 'Sneha Reddy', 'sneha@gmail.com', 'Finance', 72000),
(12, 'Arun Kumar', 'arun@gmail.com', 'IT', 65000),
(13, 'Rahul Verma', 'rahul@gmail.com', 'Sales', 45000),
(14, 'Nisha Priya', 'nisha@gmail.com', 'HR', 42000),
(15, 'Meena Devi', 'meena@gmail.com', 'HR', 60000);
'''
--solution
with dedup as (
  select * ,
  row_number() over(
    partition by employee_name, email, department order by record_id asc
    ) as rnk
  from employee_records)
  select * from dedup
  where rnk = 1;
  
  
 with dedup as (
  select * ,
  row_number() over(
    partition by employee_name, email, department order by record_id asc
    ) as rnk
  from employee_records)
DELETE FROM employee_records
WHERE record_id IN (
    SELECT record_id
    FROM dedup
    WHERE rnk > 1
);
