--question
-- Find the first and last order date for each customer using FIRST_VALUE and LAST_VALUE.

'''
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    order_amount DECIMAL(10,2)
);
INSERT INTO customers VALUES
(101, 'Arun'),
(102, 'Bala'),
(103, 'Charan'),
(104, 'Deepak'),
(105, 'Ezhil'),
(106, 'Gokul');
INSERT INTO orders VALUES
(1, 101, '2026-01-05', 1500),
(2, 101, '2026-01-12', 2500),
(3, 101, '2026-02-10', 3000),
(4, 101, '2026-03-15', 1800),

(5, 102, '2026-01-08', 4000),
(6, 102, '2026-02-18', 3500),
(7, 102, '2026-04-20', 5000),

(8, 103, '2026-02-03', 2200),

(9, 104, '2026-01-10', 1800),
(10, 104, '2026-03-09', 2800),
(11, 104, '2026-05-14', 3200),

(12, 105, '2026-01-15', 4500),
(13, 105, '2026-02-21', 5500),
(14, 105, '2026-04-11', 6500),

(15, 106, '2026-03-01', 7000);
'''
--solution
select c.customer_id, customer_name, order_id, order_date, 
first_value(order_date) over(partition by c.customer_id order by order_date rows between unbounded preceding and unbounded following) as first_order_date,
last_value(order_date) over(partition by c.customer_id order by order_date rows between unbounded preceding and unbounded following) as last_order_date
from customers as c 
left join orders as o
on c.customer_id = o.customer_id 
