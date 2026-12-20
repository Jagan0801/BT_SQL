use sales;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    signup_date DATE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(30),
    price INT
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    status VARCHAR(20),
    foreign Key(customer_id) references customers(customer_id),
    foreign key (product_id)  references products(product_id)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_method VARCHAR(30),
    amount INT,
    payment_status VARCHAR(20),
    foreign key (order_id) references orders(order_id)
);

-- customers (10 rows)
INSERT INTO customers VALUES (1,  'Arun',    'Chennai',    '2023-01-10'),
(2,  'Priya',   'Coimbatore', '2023-02-15'),
(3,  'Karthik', 'Chennai',    '2023-03-22'),
(4,  'Divya',   'Madurai',    '2023-05-01'),
(5,  'Meena',   'Bangalore',  '2023-06-18'),
(6,  'Suresh',  'Hyderabad',  '2023-08-09'),
(7,  'Anitha',  'Chennai',    '2023-09-14'),
(8,  'Ravi',    'Madurai',    '2023-10-30'),
(9,  'Kavya',   'Bangalore',  '2023-11-25'),
(10, 'Naveen',  'Coimbatore', '2023-12-12');

-- products (10 rows)
INSERT INTO products VALUES (1,  'Wireless Mouse', 'Electronics', 599),
(2,  'Keyboard',       'Electronics', 1299),
(3,  'Headphones',     'Electronics', 1999),
(4,  'Power Bank',     'Electronics', 1499),
(5,  'Notebook Pack',  'Stationery',  250),
(6,  'Pen Set',        'Stationery',  150),
(7,  'Backpack',       'Accessories', 1100),
(8,  'Water Bottle',   'Accessories', 350),
(9,  'Yoga Mat',       'Fitness',     899),
(10, 'Coffee Mug',     'Home',        299);

-- orders (10 rows)
INSERT INTO orders VALUES (1,  1, 1,  2, '2024-01-05', 'Delivered'),
(2,  2, 5,  4, '2024-01-12', 'Delivered'),
(3,  3, 3,  1, '2024-02-03', 'Cancelled'),
(4,  4, 7,  1, '2024-02-18', 'Delivered'),
(5,  1, 8,  3, '2024-03-07', 'Delivered'),
(6,  5, 2,  1, '2024-03-21', 'Returned'),
(7,  2, 6,  5, '2024-04-02', 'Delivered'),
(8,  6, 9,  2, '2024-04-15', 'Delivered'),
(9,  3, 4,  1, '2024-05-09', 'Delivered'),
(10, 4, 10, 2, '2024-05-20', 'Delivered');

-- payments (10 rows, one for each order)
INSERT INTO payments VALUES (1,  1,  'UPI', 1198, 'Paid'),
(2,  2,  'Credit Card', 1000, 'Paid'),
(3,  3,  'UPI',  1999, 'Refunded'),
(4,  4,  'Debit Card', 1100, 'Paid'),
(5,  5,  'Cash on Delivery', 1050, 'Paid'),
(6,  6,  'Credit Card', 1299, 'Refunded'),
(7,  7,  'UPI', 750, 'Paid'),
(8,  8,  'Debit Card', 1798, 'Paid'),
(9,  9,  'UPI', 1499, 'Paid'),
(10, 10, 'Cash on Delivery', 598, 'Paid');

-- SHOW ALL CUSTOMERS FROM CHENNAI. (WHERE)
select * from customers where city = "chennai";

-- SHOW ALL PRODUCTS THAT COST MORE THAN 1000. (WHERE
select * from products where price>1000;

-- SHOW PRODUCTS SORTED BY PRICE, HIGHEST FIRST. (ORDER BY)
select * from products order by price desc;

-- HOW MANY ORDERS ARE THERE IN TOTAL? (COUNT)
select count(order_id) as total_orders from orders;

-- WHAT IS THE AVERAGE PRODUCT PRICE? (AVG)
select avg(price) as avg_price from products;

-- SHOW THE TOP 3 MOST EXPENSIVE PRODUCTS. (LIMIT)
select * from products order by price desc limit 3;

-- SHOW ALL ORDERS WITH STATUS DELIVERED OR RETURNED. (IN)
select * from orders where status in ("Delivered","Returned");

-- SHOW CUSTOMERS WHOSE NAME STARTS WITH 'A'. (LIKE)
select * from customers where name like 'A%';

-- HOW MANY CUSTOMERS ARE IN EACH CITY? (GROUP BY)
select city,count(customer_id) as total_customers from customers group by city;

-- SHOW ORDERS PLACED BETWEEN FEB AND APRIL 2024. (BETWEEN)
select * from orders where order_date between '2024-02-01' and '2024-04-30';

-- SHOW EACH ORDER WITH CUSTOMER NAME AND PRODUCT NAME. (JOIN)
select o.order_id,c.name,p.product_name from orders o join customers c on o.customer_id = c.customer_id join products p on p.product_id = o.product_id;

-- FIND THE TOTAL REVENUE PER PRODUCT CATEGORY. (3-TABLE JOIN + GROUP BY)
select p.category,sum(pa.amount) as total_revenue from products p join orders o on p.product_id = o.product_id 
join payments pa on o.order_id = pa.order_id where payment_status = "paid" group by p.category;

-- WHICH CUSTOMERS HAVE NO ORDERS? (LEFT JOIN + IS NULL)
select c.name,o.order_id from customers c left join orders o on c.customer_id = o.customer_id where o.order_id is null;

-- SHOW CITIES THAT HAVE MORE THAN 1 CUSTOMER. (HAVING)
select city from customers group by city having count(customer_id) > 1;

-- FIND THE TOTAL MONEY PAID PER PAYMENT METHOD. (SUM + GROUP BY)
select payment_method,sum(amount) as total_revenue from payments group by payment_method;

-- SHOW THE TOTAL REFUNDED AMOUNT. (WHERE + SUM)
select payment_status,sum(amount) as total_refund_amount from payments where payment_status = 'Refunded';

-- FIND THE TOTAL SPEND OF EACH CUSTOMER, HIGHEST FIRST. (JOIN + ORDER BY)
select c.name,sum(pa.amount) as total_spend from customers c join orders o on c.customer_id = o.customer_id 
join payments pa on o.order_id = pa.order_id where payment_status = "paid" group by c.customer_id, c.name order by total_spend desc; 

-- ADD A COLUMN "ORDER SIZE": BIG IF QUANTITY ≥ 3, ELSE SMALL. (CASE WHEN)
select order_id,(case when quantity >=3 then 'Big' else 'Small' end) as order_size from orders;

-- LEVEL 3: ADVANCED SQL
-- SHOW PRODUCTS THAT ARE MORE EXPENSIVE THAN THE AVERAGE PRICE. (SUBQUERY)
select product_name,price from products p where price > (select avg(price) from products);

-- FIND CUSTOMERS WHO SPENT MORE THAN THE AVERAGE CUSTOMER SPEND. (SUBQUERY OR CTE)
WITH cust_spend AS (
    SELECT c.customer_id, c.name, SUM(pa.amount) AS total_spend
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN payments pa ON o.order_id = pa.order_id
    GROUP BY c.customer_id, c.name
)
SELECT name
FROM cust_spend
WHERE total_spend > (SELECT AVG(total_spend) FROM cust_spend);

-- RANK CUSTOMERS BY TOTAL SPEND. (RANK() WINDOW FUNCTION)
with total_spend as (
select c.name , sum(pa.amount) as total_spend from customers c join orders o on c.customer_id = o.customer_id join payments pa on o.order_id = pa.order_id 
group by c.customer_id, c.name 
),
rank_cust as (
select name,total_spend,rank() over(order by total_spend desc) as rnk from total_spend 
)
select * from rank_cust;

-- SHOW THE MOST EXPENSIVE PRODUCT IN EACH CATEGORY. (ROW_NUMBER() + PARTITION BY)
with ranked_products as (
select product_name,category,price,row_number() over(partition by category order by price desc) as expensive_prdct   from products
)
select product_name,category,price from ranked_products where expensive_prdct = 1;

-- FIND THE RUNNING TOTAL OF REVENUE BY ORDER DATE. (SUM() OVER (ORDER BY ...))
select
    o.order_id,
    o.order_date,
    pa.amount,
    sum(pa.amount) over (order by o.order_date, o.order_id) as running_total
from orders o
join payments pa on o.order_id = pa.order_id  
where pa.payment_status = 'Paid'               
order by o.order_date;

-- FOR EACH CUSTOMER, SHOW THE PREVIOUS ORDER DATE NEXT TO THE CURRENT ONE. (LAG())
select c.name,o.order_id,o.order_date,lag(o.order_date) over(partition by o.customer_id order by o.order_date)as previous_order_date from 
customers c join orders o on c.customer_id = o.customer_id;

-- FIND THE MONTHLY REVENUE AND THE GROWTH FROM THE LAST MONTH. (CTE + LAG())
-- CTE: revenue of each month (only paid money)
with monthly as (
select
	date_format(o.order_date, '%Y-%m') as month,  sum(pa.amount) as revenue from orders o
join payments pa on o.order_id = pa.order_id
where pa.payment_status = 'Paid' group by month                                    
)
select month, revenue, lag(revenue) over (order by month) as last_month_revenue,
revenue - lag(revenue) over (order by month) as growth,
round(100 * (revenue - lag(revenue) over (order by month)) / lag(revenue) over (order by month), 2) as growth_percent
from monthly;

-- FIND CUSTOMERS WHO ORDERED IN MORE THAN ONE CATEGORY. (COUNT(DISTINCT ...) + HAVING)
select c.name, count(distinct p.category) as category_count from customers c
join orders o   on c.customer_id = o.customer_id
join products p on o.product_id = p.product_id
group by c.customer_id, c.name
having count(distinct p.category) > 1;

-- FIND THE PERCENT OF ORDERS THAT WERE CANCELLED OR RETURNED. (CASE WHEN + COUNT)
select round(100 * sum(case when status in ('Cancelled', 'Returned') then 1 else 0 end) / count(*), 2) as bad_order_percent
from orders;

-- FIND CUSTOMERS WHO MADE A PURCHASE BUT WHOSE PAYMENT WAS REFUNDED. (MULTI-TABLE JOIN OR EXISTS)
select distinct c.name  from customers c join orders o on c.customer_id = o.customer_id
join payments pa on o.order_id = pa.order_id
where pa.payment_status = 'Refunded';






