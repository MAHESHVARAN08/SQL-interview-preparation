--question
-- Use NTILE to split customers into 4 spending quartiles.
'''
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    order_amount DECIMAL(10,2)
);
INSERT INTO customers VALUES
(101, 'Arun', 'Chennai'),
(102, 'Bala', 'Bangalore'),
(103, 'Charan', 'Hyderabad'),
(104, 'Deepak', 'Mumbai'),
(105, 'Ezhil', 'Chennai'),
(106, 'Gokul', 'Pune'),
(107, 'Hari', 'Delhi'),
(108, 'Karthik', 'Chennai'),
(109, 'Manoj', 'Bangalore'),
(110, 'Naveen', 'Hyderabad'),
(111, 'Praveen', 'Mumbai'),
(112, 'Raj', 'Chennai');
INSERT INTO orders VALUES
(1, 101, '2026-01-01', 5000),
(2, 101, '2026-01-05', 3000),
(3, 102, '2026-01-02', 12000),
(4, 102, '2026-01-08', 8000),
(5, 103, '2026-01-03', 2500),
(6, 103, '2026-01-09', 3500),
(7, 104, '2026-01-04', 20000),
(8, 105, '2026-01-05', 15000),
(9, 105, '2026-01-10', 10000),
(10, 106, '2026-01-06', 4500),
(11, 107, '2026-01-07', 6000),
(12, 107, '2026-01-12', 4000),
(13, 108, '2026-01-08', 30000),
(14, 108, '2026-01-15', 25000),
(15, 109, '2026-01-09', 7000),
(16, 110, '2026-01-10', 18000),
(17, 110, '2026-01-15', 12000),
(18, 111, '2026-01-11', 9000),
(19, 112, '2026-01-12', 40000),
(20, 112, '2026-01-20', 20000);

'''

--solution
with total as (select c.customer_id ,customer_name, sum(order_amount) as total_amount
from orders as o
inner join customers as c
on o.customer_id = c.customer_id
group by 1,2)
select *, ntile(4) over(order by total_amount desc ,customer_name asc) as spending_quartiles from total
