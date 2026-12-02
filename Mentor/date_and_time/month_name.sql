--question
'''
Group sales by month and year, and show the month name.

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    sale_date DATE,
    sale_amount NUMERIC(12,2)
);
INSERT INTO sales
(sale_id, product_name, category, sale_date, sale_amount)
VALUES
(1, 'Laptop', 'Electronics', '2025-01-05', 55000),
(2, 'Mobile', 'Electronics', '2025-01-15', 25000),
(3, 'Laptop', 'Electronics', '2025-02-10', 60000),
(4, 'Tablet', 'Electronics', '2025-02-20', 18000),
(5, 'Mobile', 'Electronics', '2025-03-12', 30000),
(6, 'Laptop', 'Electronics', '2025-03-25', 65000),
(7, 'Keyboard', 'Accessories', '2025-01-08', 2500),
(8, 'Mouse', 'Accessories', '2025-01-22', 1500),
(9, 'Keyboard', 'Accessories', '2025-02-14', 3000),
(10, 'Mouse', 'Accessories', '2025-02-28', 2000),
(11, 'Keyboard', 'Accessories', '2025-03-05', 3500),
(12, 'Mouse', 'Accessories', '2025-03-18', 1800),
(13, 'Laptop', 'Electronics', '2026-01-10', 70000),
(14, 'Mobile', 'Electronics', '2026-01-20', 35000),
(15, 'Tablet', 'Electronics', '2026-02-12', 22000),
(16, 'Laptop', 'Electronics', '2026-02-25', 75000),
(17, 'Keyboard', 'Accessories', '2026-03-08', 4000),
(18, 'Mouse', 'Accessories', '2026-03-21', 2500);
'''

--solution
select extract(year from sale_date) as year, extract(month from sale_date) as month,
to_char(sale_date,'FMMonth') as month_name, sum(sale_amount) as total_sales from sales
--group by extract(year from sale_date),extract(month from sale_date), to_char(sale_date,'FMMonth')
group by 1,2,3
