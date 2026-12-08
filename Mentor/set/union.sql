'''
question
Combine customer lists from two regional tables without duplicates (UNION).

CREATE TABLE north_customers (
    customer_id INT,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE south_customers (
    customer_id INT,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);
INSERT INTO north_customers VALUES
(1, 'Arun', 'Chennai'),
(2, 'Bala', 'Bangalore'),
(3, 'Charan', 'Hyderabad'),
(4, 'David', 'Mumbai');

INSERT INTO south_customers VALUES
(3, 'Charan', 'Hyderabad'),
(4, 'David', 'Mumbai'),
(5, 'Ezhil', 'Coimbatore'),
(6, 'Farhan', 'Madurai');
'''
--solution

select customer_id,customer_name,city from north_customers
union
select customer_id,customer_name,city from south_customers
