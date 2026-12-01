--question
--Use DENSE_RANK to find the 2nd highest-selling product in each category.

'''
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50)
);
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    product_id INT,
    sale_date DATE,
    quantity INT,
    sale_amount DECIMAL(12,2)
);
INSERT INTO products VALUES
(101, 'Laptop', 'Electronics'),
(102, 'Mobile', 'Electronics'),
(103, 'Tablet', 'Electronics'),
(104, 'Headphones', 'Electronics'),
(105, 'Keyboard', 'Accessories'),
(106, 'Mouse', 'Accessories'),
(107, 'Monitor Stand', 'Accessories'),
(108, 'USB Hub', 'Accessories'),
(109, 'Office Chair', 'Furniture'),
(110, 'Office Desk', 'Furniture'),
(111, 'Bookshelf', 'Furniture'),
(112, 'Filing Cabinet', 'Furniture');
INSERT INTO sales VALUES
(1, 101, '2026-01-01', 10, 550000),
(2, 101, '2026-01-15', 5, 275000),
(3, 102, '2026-01-05', 20, 500000),
(4, 102, '2026-01-20', 10, 250000),
(5, 103, '2026-01-10', 15, 270000),
(6, 104, '2026-01-12', 30, 150000),

(7, 105, '2026-01-02', 50, 75000),
(8, 105, '2026-01-18', 30, 45000),
(9, 106, '2026-01-04', 80, 64000),
(10, 106, '2026-01-22', 40, 32000),
(11, 107, '2026-01-08', 25, 50000),
(12, 108, '2026-01-14', 60, 72000),

(13, 109, '2026-01-03', 12, 180000),
(14, 109, '2026-01-19', 8, 120000),
(15, 110, '2026-01-06', 10, 250000),
(16, 110, '2026-01-25', 5, 125000),
(17, 111, '2026-01-11', 15, 90000),
(18, 112, '2026-01-16', 20, 100000);
'''

--solution
with total as (select product_id , sum(sale_amount) as total_sales from sales
group by 1),
rnk as (select p.product_id , category, product_name, total_sales , 
dense_rank() over(partition by category order by total_sales desc) as sales_rank
from products as p
left join total as t
on p.product_id = t.product_id )
select * from rnk 
where sales_rank = 2
