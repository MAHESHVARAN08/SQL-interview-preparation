--QUESTION 
'''
Use LAG and LEAD to show each customer’s previous and next order amount.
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
(105, 'Ezhil');
INSERT INTO orders VALUES
(1, 101, '2026-01-01', 1500),
(2, 101, '2026-01-05', 2500),
(3, 101, '2026-01-10', 3000),
(4, 101, '2026-01-15', 1800),

(5, 102, '2026-01-02', 4000),
(6, 102, '2026-01-08', 3500),
(7, 102, '2026-01-12', 5000),

(8, 103, '2026-01-03', 2200),

(9, 104, '2026-01-04', 1800),
(10, 104, '2026-01-09', 2800),
(11, 104, '2026-01-14', 3200),

(12, 105, '2026-01-06', 4500),
(13, 105, '2026-01-11', 5500);
'''
--solution
select c.customer_id, order_id, order_date, order_amount, 
lag(order_amount) over(partition by o.customer_id order by order_id asc) as previous_order_amount,
lead(order_amount) over(partition by o.customer_id order by order_id asc) as next_order_amount
from orders as o
inner join customers as c
on o.customer_id = c.customer_id
