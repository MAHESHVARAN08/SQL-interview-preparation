--question
'''
CREATE TABLE monthly_sales (
    sales_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    sales_month DATE,
    sales_amount DECIMAL(12,2)
);
INSERT INTO monthly_sales VALUES
(1, 'Laptop', '2026-01-01', 50000),
(2, 'Laptop', '2026-02-01', 60000),
(3, 'Laptop', '2026-03-01', 70000),
(4, 'Laptop', '2026-04-01', 55000),
(5, 'Laptop', '2026-05-01', 80000),
(6, 'Laptop', '2026-06-01', 90000),

(7, 'Mobile', '2026-01-01', 30000),
(8, 'Mobile', '2026-02-01', 35000),
(9, 'Mobile', '2026-03-01', 40000),
(10, 'Mobile', '2026-04-01', 45000),
(11, 'Mobile', '2026-05-01', 42000),
(12, 'Mobile', '2026-06-01', 50000),

(13, 'Tablet', '2026-01-01', 20000),
(14, 'Tablet', '2026-02-01', 25000),
(15, 'Tablet', '2026-03-01', 30000),
(16, 'Tablet', '2026-04-01', 28000),
(17, 'Tablet', '2026-05-01', 35000),
(18, 'Tablet', '2026-06-01', 40000);
'''

--solution
select product_name, sales_month, sales_amount,
round(avg(sales_amount) over(partition by product_name order by sales_month asc rows between 2 preceding and current row),2) as moving_avg_3_month
from monthly_sales

--question 
-- If the requirement is to display NULL until three months of history are available, you would need an additional condition.

--solution
SELECT
    product_name,
    sales_month,
    sales_amount,
    CASE
        WHEN COUNT(*) OVER (
            PARTITION BY product_name
            ORDER BY sales_month
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ) = 3
        THEN ROUND(
            AVG(sales_amount) OVER (
                PARTITION BY product_name
                ORDER BY sales_month
                ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
            ), 2
        )
        ELSE NULL
    END AS moving_avg_3_month
FROM monthly_sales;

--question
-- Calendar-month logic = previous actual calendar periods, including checking whether any month is missing.

--solution

SELECT
    curr.product_name,
    curr.sales_month,
    curr.sales_amount,
    CASE
        WHEN prev1.sales_month IS NOT NULL
         AND prev2.sales_month IS NOT NULL
        THEN ROUND(
            (
                curr.sales_amount
                + prev1.sales_amount
                + prev2.sales_amount
            ) / 3.0,
            2
        )
        ELSE NULL
    END AS moving_avg_3_month
FROM monthly_sales curr

LEFT JOIN monthly_sales prev1
    ON curr.product_name = prev1.product_name
    AND prev1.sales_month = curr.sales_month - INTERVAL '1 month'

LEFT JOIN monthly_sales prev2
    ON curr.product_name = prev2.product_name
    AND prev2.sales_month = curr.sales_month - INTERVAL '2 months'

ORDER BY curr.product_name, curr.sales_month;
