--question
'''
Calculate the average number of days between order placement and delivery.

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    delivery_date DATE,
    order_amount NUMERIC(10,2),
    order_status VARCHAR(20)
);
INSERT INTO orders
(order_id, customer_id, order_date, delivery_date, order_amount, order_status)
VALUES
(1, 101, '2026-11-01', '2026-11-04', 1500, 'Delivered'),
(2, 102, '2026-11-03', '2026-11-08', 2500, 'Delivered'),
(3, 103, '2026-11-05', '2026-11-06', 3200, 'Delivered'),
(4, 104, '2026-11-07', '2026-11-14', 1800, 'Delivered'),
(5, 105, '2026-11-10', '2026-11-13', 4500, 'Delivered'),
(6, 106, '2026-11-12', '2026-11-20', 1200, 'Delivered'),
(7, 107, '2026-11-15', '2026-11-17', 2800, 'Delivered'),
(8, 108, '2026-11-17', '2026-11-25', 3500, 'Delivered'),
(9, 109, '2026-11-19', '2026-11-22', 2200, 'Delivered'),
(10, 110, '2026-11-21', '2026-11-30', 5000, 'Delivered'),
(11, 101, '2026-11-23', '2026-11-26', 6000, 'Delivered'),
(12, 102, '2026-11-25', '2026-12-01', 900, 'Delivered'),
(13, 103, '2026-11-27', '2026-12-02', 1700, 'Delivered'),
(14, 104, '2026-11-28', NULL, 4000, 'Pending'),
(15, 105, '2026-11-29', NULL, 2100, 'Shipped');
'''

--solution
with diff as (select *, delivery_date - order_date as difference from orders)
select  avg(difference) as avg_delivery_day from diff
