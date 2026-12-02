--question
-- Find all orders placed in the last 30 days.
'''
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    order_amount NUMERIC(10,2),
    order_status VARCHAR(20)
);
INSERT INTO orders (order_id, customer_id, order_date, order_amount, order_status)
VALUES
(1, 101, CURRENT_DATE - INTERVAL '2 days', 1500, 'Completed'),
(2, 102, CURRENT_DATE - INTERVAL '5 days', 2500, 'Pending'),
(3, 103, CURRENT_DATE - INTERVAL '10 days', 3200, 'Completed'),
(4, 101, CURRENT_DATE - INTERVAL '15 days', 1800, 'Cancelled'),
(5, 104, CURRENT_DATE - INTERVAL '20 days', 4500, 'Completed'),
(6, 105, CURRENT_DATE - INTERVAL '25 days', 1200, 'Pending'),
(7, 102, CURRENT_DATE - INTERVAL '30 days', 2800, 'Completed'),
(8, 103, CURRENT_DATE - INTERVAL '35 days', 3500, 'Completed'),
(9, 104, CURRENT_DATE - INTERVAL '40 days', 2200, 'Cancelled'),
(10, 105, CURRENT_DATE - INTERVAL '50 days', 5000, 'Completed'),
(11, 101, CURRENT_DATE, 6000, 'Completed'),
(12, 106, CURRENT_DATE - INTERVAL '1 day', 900, 'Pending'),
(13, 107, CURRENT_DATE - INTERVAL '29 days', 1700, 'Completed'),
(14, 108, CURRENT_DATE - INTERVAL '60 days', 4000, 'Completed'),
(15, 109, CURRENT_DATE - INTERVAL '12 days', 2100, 'Pending');
'''

--solution
select order_id, customer_id, order_date, order_amount, order_status 
from orders 
where order_date between current_date - interval'30 days' and current_date
