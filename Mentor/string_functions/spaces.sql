--question
'''
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(100),
    email VARCHAR(150)
);
INSERT INTO customers
(customer_id, customer_name, city, email)
VALUES
(101, '  arun kumar  ', '  chennai  ', 'ARUN@GMAIL.COM'),
(102, 'PRIYA SHARMA', 'mUMbai', 'priya@yahoo.com'),
(103, '  karthik raj', '  BANGALORE', 'KARTHIK@OUTLOOK.COM'),
(104, 'DIVYA LAKSHMI  ', 'hyderabad  ', 'divya@gmail.com'),
(105, '  RAMESH BABU  ', '  coimbatore  ', 'RAMESH@GMAIL.COM'),
(106, 'meena devi', 'CHENNAI', 'MEENA@YAHOO.COM'),
(107, ' VIJAY ANAND ', 'madurai ', 'vijay@gmail.com'),
(108, 'SNEHA REDDY', '  pune', 'SNEHA@OUTLOOK.COM'),
(109, '  rahul verma  ', 'DELHI', 'RAHUL@GMAIL.COM'),
(110, 'anitha mary ', '  trichy  ', 'ANITHA@YAHOO.COM');
'''
select customer_id , initcap(lower(trim(customer_name))) as customer_name , initcap(lower(trim(city))) as city, email from customers
