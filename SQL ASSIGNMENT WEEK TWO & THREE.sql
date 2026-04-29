-- CREATE schema assignment


CREATE SCHEMA assignment;
set search_path to assignment;

-- CREATE Customers table in the assignment schema
CREATE TABLE assignment.customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    phone_number VARCHAR(50),
    registration_date DATE,
    membership_status VARCHAR(10)
);
-- CREATE Products table in the assignment schema
CREATE TABLE assignment.products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10, 2),
    supplier VARCHAR(100),
    stock_quantity INT
);
-- CREATE Sales table in the assignment schema
CREATE TABLE assignment.sales (
    sale_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity_sold INT,
    sale_date DATE,
    total_amount DECIMAL(10, 2),
    FOREIGN KEY (customer_id) REFERENCES assignment.customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES assignment.products(product_id)
);

-- CREATE Inventory table in the assignment schema
CREATE TABLE assignment.inventory (
    product_id INT PRIMARY KEY,
    stock_quantity INT,
    FOREIGN KEY (product_id) REFERENCES assignment.products(product_id)
);

-- Inserting data into assignment.Customers table
INSERT INTO assignment.Customers 
(customer_id, first_name, last_name, email, phone_number, registration_date, membership_status) 
VALUES
(1, 'Karen', 'Molina', 'gonzalezkimberly@glass.com', '(728)697-1206', '2020-08-27', 'Bronze'),
(2, 'Elizabeth', 'Archer', 'tramirez@gmail.com', '778.104.6553', '2023-08-28', 'Silver'),
(3, 'Roberta', 'Massey', 'davislori@gmail.com', '+1-365-606-7458x399', '2024-06-12', 'Bronze'),
(4, 'Jacob', 'Adams', 'andrew72@hotmail.com', '246-459-1425x462', '2023-02-10', 'Gold'),
(5, 'Cynthia', 'Lowery', 'suarezkiara@ramsey.com', '001-279-688-8177x4015', '2020-11-13', 'Silver'),
(6, 'Emily', 'King', 'igoodwin@howard.com', '(931)575-5422x5900', '2021-05-01', 'Silver'),
(7, 'Linda', 'Larsen', 'pware@yahoo.com', '289-050-2028x7673', '2021-08-20', 'Silver'),
(8, 'Angela', 'Hanson', 'zanderson@gmail.com', '+1-403-917-3585', '2023-03-17', 'Bronze'),
(9, 'Whitney', 'Wilson', 'norma70@yahoo.com', '001-594-317-6656', '2024-01-27', 'Bronze'),
(10, 'Angela', 'Atkins', 'burnsjorge@medina.org', '344.217.5788', '2025-02-05', 'Silver'),
(11, 'Gary', 'Lucero', 'ssnyder@hotmail.com', '001-842-595-7853', '2024-10-08', 'Silver'),
(12, 'Matthew', 'Romero', 'jennifer22@gmail.com', '556.328.91896', '2022-04-07', 'Bronze'),
(13, 'Ronald', 'Thompson', 'hramos@hayes.biz', '298-487-2483', '2023-07-31', 'Bronze'),
(14, 'Suzanne', 'Anderson', 'michaelcole@ruiz-ware.com', '+1-018-029-7257', '2023-11-02', 'Bronze'),
(15, 'Mary', 'Kelly', 'matthewmurphy@gmail.com', '(845)934-9x286', '2021-01-20', 'Bronze'),
(16, 'John', 'George', 'burnettlauren@gmail.com', '+1-708-200-4286', '2022-05-17', 'Bronze'),
(17, 'James', 'Rodriguez', 'brownbrian@blair-sanford.com', '8826047658', '2022-11-25', 'Gold'),
(18, 'Steven', 'Burnett', 'zblackburn@yahoo.com', '(055)912-6726x1246', '2020-01-28', 'Gold'),
(19, 'Jonathan', 'White', 'millsseth@choi-kelly.org', '755-979-1934x772', '2022-02-06', 'Bronze'),
(20, 'Christopher', 'Santiago', 'heidimaddox@hotmail.com', '118-589-6973x058', '2021-10-16', 'Silver'),
(21, 'John', 'Diaz', 'gsmith@hotmail.com', '369.915.4337', '2022-09-17', 'Gold'),
(22, 'Curtis', 'Rose', 'ryanmartinez@moore.com', '(921)461-2128', '2021-12-14', 'Bronze'),
(23, 'Charles', 'Hughes', 'jonesangela@frank-lynn.com', '(152)603-5387x8994', '2024-07-29', 'Silver'),
(24, 'Sarah', 'Cooke', 'whitedennis@tucker.org', '(641)830-6756x56741', '2024-12-15', 'Bronze'),
(25, 'Luis', 'Harrison', 'melvin70@gmail.com', '516.509.9493', '2021-08-19', 'Silver'),
(26, 'Annette', 'Greene', 'aaron68@hall.com', '(733)734-1847x1078', '2025-04-12', 'Bronze'),
(27, 'Melissa', 'Jacobson', 'becklarry@gmail.com', '562-245-7784x4729', '2023-04-28', 'Bronze'),
(28, 'Julie', 'Gardner', 'adamsrodney@hall.com', '+1-014-029-3206x188', '2024-03-31', 'Gold'),
(29, 'Margaret', 'Taylor', 'lfuller@hotmail.com', '(299)340-8900x297', '2021-09-06', 'Bronze'),
(30, 'Erika', 'Mckee', 'wsmith@gmail.com', '(160)040-7321', '2021-05-25', 'Silver'),
(31, 'Donna', 'Whitney', 'justinnicholson@gmail.com', '7086491657', '2022-08-07', 'Gold'),
(32, 'Kristina', 'Wade', 'ashley30@richards-young.com', '603-604-2831x303', '2024-03-16', 'Silver'),
(33, 'Joshua', 'Green', 'ihartman@yahoo.com', '988-232-8285x00933', '2024-05-14', 'Silver'),
(34, 'John', 'Leblanc', 'herickson@green.info', '229.016.2527x20209', '2022-12-24', 'Silver'),
(35, 'Nicholas', 'Campbell', 'ghernandez@hotmail.com', '(982)215-6626', '2022-06-06', 'Gold'),
(36, 'Christopher', 'Hicks', 'ryan48@gmail.com', '884.881.7758', '2021-04-03', 'Silver'),
(37, 'Craig', 'Miller', 'scampbell@johnson.net', '390-328-7286x021', '2024-04-30', 'Silver'),
(38, 'Jennifer', 'Bailey', 'dwright@hotmail.com', '001-992-011-9250', '2022-09-07', 'Silver'),
(39, 'Emma', 'Davis', 'lisalester@hotmail.com', '911.706.3025', '2021-06-04', 'Gold'),
(40, 'Michael', 'Wilson', 'lmerritt@wallace-wang.com', '462.021.3233', '2025-01-14', 'Bronze'),
(41, 'Sarah', 'Church', 'deniseramos@gmail.com', '(840)285-3653x61868', '2021-03-14', 'Silver'),
(42, 'Carolyn', 'Stevenson', 'george62@garrison.net', '040.179.1155', '2024-07-26', 'Silver'),
(43, 'Sarah', 'Cole', 'amandamartin@hotmail.com', '481-651-5206x4800', '2024-07-27', 'Silver'),
(44, 'Jeremiah', 'Lozano', 'bethany38@lopez.net', '846-327-7426', '2023-01-02', 'Bronze'),
(45, 'Leslie', 'Boyd', 'cartermorgan@scott-franco.com', '+1-583-786-3525', '2022-10-22', 'Silver'),
(46, 'Carrie', 'Anderson', 'stevenlivingston@yahoo.com', '+1-086-709-5530x6149', '2024-08-23', 'Gold'),
(47, 'Jared', 'Davis', 'mooretodd@cook.com', '001-069-544-8807x2397', '2022-08-29', 'Bronze'),
(48, 'James', 'Soto', 'patriciaburns@yahoo.com', '129.857.8193x421', '2023-01-27', 'Gold'),
(49, 'Cody', 'Kline', 'bradfordleslie@hotmail.com', '+1-710-706-3703x7998', '2022-06-28', 'Bronze'),
(50, 'Jennifer', 'Perkins', 'austinowens@hill.info', '762.009.1882', '2020-10-19', 'Silver');


select * from assignment.customers;

-- Inserting data into assignment.Products table
INSERT INTO assignment.Products 
(product_id, product_name, category, price, supplier, stock_quantity) 
VALUES
(1, 'Laptop', 'Electronics', 999.99, 'Dell', 50),
(2, 'Smartphone', 'Electronics', 799.99, 'Samsung', 150),
(3, 'Washing Machine', 'Appliances', 499.99, 'LG', 30),
(4, 'Headphones', 'Accessories', 199.99, 'Sony', 100),
(5, 'Refrigerator', 'Appliances', 1200.00, 'Whirlpool', 40),
(6, 'Smart TV', 'Electronics', 1500.00, 'Samsung', 20),
(7, 'Microwave', 'Appliances', 180.00, 'Panasonic', 75),
(8, 'Blender', 'Appliances', 50.00, 'Ninja', 200),
(9, 'Gaming Console', 'Electronics', 350.00, 'Sony', 60),
(10, 'Wireless Mouse', 'Accessories', 25.00, 'Logitech', 300),
(11, 'Keyboard', 'Accessories', 49.99, 'Logitech', 250),
(12, 'Monitor', 'Electronics', 250.00, 'Acer', 120),
(13, 'External Hard Drive', 'Electronics', 80.00, 'Seagate', 90),
(14, 'Tablet', 'Electronics', 400.00, 'Apple', 70),
(15, 'Smartwatch', 'Electronics', 199.99, 'Apple', 120);

select * from assignment.products;

-- Inserting data into assignment.Sales table
INSERT INTO assignment.Sales 
(sale_id, customer_id, product_id, quantity_sold, sale_date, total_amount) 
VALUES
(1, 1, 1, 1, '2023-07-15', 999.99),
(2, 2, 2, 2, '2023-08-20', 1599.98),
(3, 3, 3, 1, '2023-09-10', 499.99),
(4, 4, 4, 3, '2023-07-25', 599.97),
(5, 5, 5, 1, '2023-06-18', 1200.00),
(6, 6, 6, 1, '2023-10-05', 1500.00),
(7, 7, 7, 1, '2023-08-01', 180.00),
(8, 8, 8, 2, '2023-09-02', 100.00),
(9, 9, 9, 1, '2023-10-10', 350.00),
(10, 10, 10, 3, '2023-11-12', 75.00),
(11, 11, 11, 2, '2023-12-01', 100.00),
(12, 12, 12, 1, '2023-12-07', 250.00),
(13, 13, 13, 1, '2024-01-15', 80.00),
(14, 14, 14, 1, '2024-02-05', 400.00),
(15, 15, 15, 1, '2024-01-05', 199.99);

 select * from assignment.Sales;

-- Inserting data into assignment.Inventory table
INSERT INTO assignment.inventory 
(product_id, stock_quantity) 
VALUES
(1, 50),
(2, 150),
(3, 30),
(4, 100),
(5, 40),
(6, 20),
(7, 75),
(8, 200),
(9, 60),
(10, 300),
(11, 250),
(12, 120),
(13, 90),
(14, 70),
(15, 120);

select * from assignment.inventory ;

-- Select all data from assignment.Customers table
SELECT * FROM assignment.Customers;

-- Select all data from assignment.Products table
SELECT * FROM assignment.Products;

-- Select all data from assignment.Sales table
SELECT * FROM assignment.Sales;

-- Select all data from assignment.Inventory table
SELECT * FROM assignment.Inventory;

--EXERCISE 

-- 1. Write a query to select all data from the `Customers` table.

select * from assignment.Customers;


-- 2. Write a query to select the total number of products from the `Products` table.
select COUNT(*) as total_products 
from assignment.products;


-- 3. Write a query to select the product name and its price from the `Products` table where the price is greater than 500.

select 
product_name,price 
from assignment.products
where price > 50;

-- 4. Write a query to find the average price of all products from the `Products` table.

select  
AVG(price) as average_price
from assignment.products;

-- 5. Write a query to find the total sales amount across all records from the `Sales` table.
select 
SUM(total_amount) as total_sales 
from assignment.sales;

-- 6. Write a query to select distinct membership statuses from the `Customers` table.
select
distinct(membership_status) 
from assignment.customers;


-- 7. Write a query to concatenate first and last names of all customers and show the result as `full_name`.
select 
CONCAT(first_name,last_name) as  full_name  
from assignment.customers;



-- 8. Write a query to find all products in the `Products` table where the category is 'Electronics'.
select * from assignment.products
where category = 'Electronics';


-- 9. Write a query to find the highest price from the `Products` table.
select
MAX(price) as highest_price 
from assignment.products;

-- 10. Write a query to count the number of sales for each product from the `Sales` table.
select 
count(products) as total_count
 from assignment.products;

-- 11. Write a query to find the total quantity sold for each product from the `Sales` table.
select  
SUM(quantity_sold) as total_quantity 
from assignment.sales;

-- 12. Write a query to find the lowest price of products in the `Products` table.
select  
MIN(price) as products_price  
 from assignment.products;

-- 13. Write a query to find customers who have purchased products with a price greater than 1000.
select  * from assignment.products 
where price > 1000;


-- 14. Write a query to join the `Sales` and `Products` tables on product_id, and Show product name and total sales amount per product
select 
p.product_name, 
COUNT(p.product_id) as total_sales  
from assignment.products p 
join  assignment.sales s 
on p.product_id = s.product_id
group by p.product_name;



-- 15. Write a query to join the `Customers` and `Sales` tables and find the total amount spent by each customer.
select 
r.total_amount, 
SUM(r.customer_id) as total_spending   
from assignment.sales r  
join assignment.customers h 
on r.customer_id = h.customer_id
group by r.total_amount;

-- 16. Write a query to join the `Customers`, `Sales`, and `Products` tables, and show each customer's first and last name, product name, and quantity sold.

select  
c.first_name,c.last_name, p.stock_quantity, p.product_name
from  assignment.customers c    
join  assignment.sales s  
on c.customer_id = s.customer_id
join assignment.products p  
on s.product_id = p.product_id ;



-- 17. Write a query to perform a self-join on the `Customers` table and find all pairs of customers who have the same membership status.
select
c.first_name as customer_1, 
d.last_name as customer_2,
c.membership_status  
 from assignment.customers c  
 join assignment.customers d  
 on c.membership_status = d.membership_status;


-- 18. Write a query to join the `Sales` and `Products` tables, and calculate the total number of sales for each product.
select   
p.product_name,
count(p.product_id) as total_sales  
from assignment.products p  
join assignment.sales s 
on p.product_id = s.product_id
group by p.product_name;


-- 19. Write a query to find the products in the `Products` table where the stock quantity is less than 10.
 select  
 count(*) as total_stock_quantity
 from assignment.products
where stock_quantity < 10;
 

-- 20. Write a query to join the `Sales` table and the `Products` table, and find products with total sales quantity greater than 5.
select  
p.product_name,
SUM(stock_quantity) as total_quantity_sold
from assignment.products p 
join assignment.sales s 
on p.product_id= s.product_id
group by p.product_name 
having SUM(stock_quantity)>5;

-- 21. Write a query to select customers who have purchased products that are either in the 'Electronics' or 'Appliances' category.
select  distinct   
c.first_name, c.last_name  
from assignment.customers c  
join assignment.sales s  
on c.customer_id= s.customer_id 
join assignment.products p 
on s.product_id = p.product_id 
where p.category in('Electronics', 'Appliances');


-- 22. Write a query to calculate the total sales amount per product and group the result by product name.
select
p.product_name, 
SUM(s.sales_amount) as total_sales
from assignment.sales  s
join assignment.products p 
on s.product_id = p.product_id
group by p.product_name;


-- 23. Write a query to join the `Sales` table with the `Customers` table and select customers who made a purchase in the year 2023.
select 
c.first_name, c.last_name,
s.sale_date 
from assignment.sales s 
join assignment.customers c  
on s.customer_id = c.customer_id 
where s.sale_date between '2023-01-01' and '2023-12-31';

-- 24. Write a query to find the customers with the highest total sales in 2023.
select 
c.first_name, c.last_name,
SUM(s.total_amount) as total_spent 
from assignment.sales s 
join assignment.customers c  
on s.customer_id = c.customer_id 
where s.sale_date between '2023-01-01' and '2023-12-31'
group by c.first_name, c.last_name
order by total_spent desc;

-- 25. Write a query to join the `Products` and `Sales` tables and select the most expensive product sold.
select 
p.product_name,
p.price  
from assignment.products p
join assignment.sales s 
on p.product_id = p.product_id 
order by p.price desc  
limit 1;

-- 26. Write a query to find the total number of customers who have purchased products worth more than 500.
select 
count(distinct s.customer_id) as high_customer_count
from assignment.sales s   
join assignment.products p
on s.product_id = p.product_id 
where p.price > 500;

-- 27. Write a query to join the `Products`, `Sales`, and `Customers` tables and find the total number of sales made by customers who are in the 'Gold' membership tier.
select
count(s.sale_id) as total_sales
from assignment.sales s 
join assignment.customers c 
on s.customer_id = c.customer_id 
join assignment.products p
on s.product_id = p.product_id  
where c.membership_status= 'Gold';

-- 28. Write a query to join the `Products` and `Inventory` tables and find all products that have low stock (less than 10).
select   
p.product_id,s.stock_quantity 
from assignment.products p
join assignment.inventory s 
on p.product_id = s.product_id 
where s.stock_quantity < 10;


-- 29. Write a query to find customers who have purchased more than 5 products and show the total quantity of products they have bought.
select 
customer_id,
SUM(quantity_sold) as total_quantity 
from assignment.sales 
group by customer_id 
having sum(quantity_sold) >= 1;

-- 30. Write a query to find the average quantity sold per product.

select 
product_id,
avg(quantity_sold) as average_quantity_sold 
from assignment.sales 
group by product_id;

-- 31. Write a query to find the number of sales made in the month of December 2023.
select 
count(sale_id) as december_sales_count  
from assignment.sales 
where sale_date between  '2023-12-01'and '2023-12-31';

-- 32. Write a query to find the total amount spent by each customer in 2023 and list the customers in descending order.

select 
c.customer_id, c.first_name,c.last_name,
sum(s.total_amount) as total_spent
from assignment.sales s 
join assignment.customers c 
on s.customer_id = c.customer_id
where sale_date between  '2023-12-01'and '2023-12-31'
group by c.customer_id,c.first_name,c.last_name 
order by total_spent desc;

-- 33. Write a query to find all products that have been sold but have less than 5 units left in stock.
select distinct 
p.product_name,a.stock_quantity 
from assignment.sales s
join assignment.inventory a 
on s.product_id = a.product_id 
join assignment.products p 
on s.product_id = p.product_id
where a.stock_quantity 
< 5;

-- 34. Write a query to find the total sales for each product and order the result by the highest sales.
select  
p.product_name,b.stock_quantity,
SUM(total_amount) as total_highest_sales 
from assignment.sales s
join assignment.products p
on s.product_id = p.product_id 
join assignment.inventory b 
on s.product_id = b.product_id
group by p.product_name,b.stock_quantity
order by  total_highest_sales desc;

-- 35. Write a query to find all customers who bought products within 7 days of their registration date.
select  
c.customer_id,c.first_name,c.last_name,c.registration_date,s.sale_date 
from assignment.customers c 
join assignment.sales s 
on c.customer_id = s.customer_id 
where s.sale_date<=c.registration_date + interval '7 days'
 and s.sale_date>=c.registration_date ;



-- 36. Write a query to join the `Sales` table with the `Products` table and filter the results by products priced between 100 and 500.
select
s.sale_id,p.product_name,p.price,s.quantity_sold 
from assignment.sales s 
join assignment.products p 
on s.product_id = p.product_id 
where p.price between 100 and 500;

-- 37. Write a query to find the most frequent customer who made purchases from the `Sales` table.
select 
customer_id,
count(sale_id) as purchase_frequency 
from assignment.sales 
group by customer_id 
order by purchase_frequency  desc 
limit 1;

-- 38. Write a query to find the total quantity of products sold per customer.
select 
customer_id,
count(sale_id) as total_quantity_sold  
from assignment.sales 
group by customer_id;

-- 39. Write a query to find the products with the highest stock and lowest stock, and display them together in a single result set.
select 
max(stock_quantity) as highest_stock,
min(stock_quantity) as lowest_stock  
from assignment.inventory;

-- 40. Write a query to find products whose names contain the word 'Phone' and their total sales.
select 
product_name,
sum(sale_amount) as total_sales 
from assignment.products
where product_name like '%Phone%'
group by product_name;


-- 41. Write a query to perform an `INNER JOIN` between `Customers` and `Sales`, then display the total sales amount and the product names for customers in the 'Gold' membership status.

select
p.product_name,
sum(s.total_amount) as total_sales 
from assignment.sales s
inner join assignment.products p
on s.product_id = p.product_id 
inner join customers c 
on s.customer_id = c.customer_id  
group by p.product_name;

-- 42. Write a query to find the total sales of products by category.

select 
category,
sum(total_amount) as total_sales 
from assignment.products p
join assignment.sales s
on p.product_id = s.product_id 
group by category;


-- 43. Write a query to join the `Products` table with the `Sales` table, and calculate the total sales for each product, grouped by month and year.

select 
p.product_name, 
date_trunc('Month',s.sale_date) as sale_month, 
sum(s.total_amount) as total_sales 
from assignment.products p 
join assignment.sales s 
on p.product_id = s.product_id 
group by p.product_name,sale_month 
order by sale_month desc;


-- 44. Write a query to join the `Sales` and `Inventory` tables and find products that have been sold but still have stock remaining.
select distinct 
p.product_name, b.stock_quantity
from assignment.products p
join assignment.sales s 
on p.product_id = s.product_id 
join assignment.inventory b 
on p.product_id = b.product_id
where b.stock_quantity > 0;

-- 45. Write a query to find the top 5 customers who have made the highest purchases.
select 
c.first_name,c.last_name,
sum(s.total_amount) as total_spent 
 from assignment.customers c 
 join assignment.sales s
 on c.customer_id = s.customer_id
 group by c.first_name,c.last_name
 order by total_spent desc
 limit 5;
 


-- 46. Write a query to calculate the total number of unique products sold in 2023.

select 
count(distinct product_id) as unique_products_2023
from  assignment.sales 
where sale_date between  '2023-12-01'and '2023-12-31';


-- 47. Write a query to find the products that have not been sold in the last 6 months.
select 
product_name
from  assignment.products 
where product_id not in ( 
select product_id
from  assignment.sales 
where sale_date>=current_date - interval '6 months');




-- 48. Write a query to select the products with a price range between $200 and $800, and find the total quantity sold for each
select
p.product_name,
SUM(stock_quantity) as total_quantity_sold 
from assignment.products p 
join assignment.sales s 
on p.product_id = s.product_id 
where p.price between 200 and 800
group by p.product_name;


-- 49. Write a query to find the customers who spent the most money in the year 2023.
select 
c.first_name,c.last_name,
sum(s.total_amount) as total_spent 
 from assignment.customers c 
 join assignment.sales s
 on c.customer_id = s.customer_id
 where sale_date between  '2023-12-01'and '2023-12-31'
 group by c.first_name,c.last_name
 order by total_spent desc;


-- 50. Write a query to select the products that have been sold more than 100 times and have a price greater than 200.
select 
p.product_name, 
count(sale_id) as times_sold 
from  assignment.products p 
join assignment.sales s
on p.product_id = s.product_id 
where p.price > 200
group by p.product_name
having count(s.sale_id) > 100;

-- SUBQUERY QUESTIONS

-- 51. Which customers have spent more than the average spending of all customers?

-- 52. Which products are priced higher than the average price of all products?
select 
product_name,price 
from assignment.products 
where price > (select avg(price) 
from assignment.products);

-- 53. Which customers have never made a purchase?
select 
first_name,last_name
from assignment.customers 
where customer_id not in(select customer_id from assignment.sales);

-- 54. Which products have never been sold?
select 
product_name
from assignment.products 
where product_id not in (select product_id from assignment.sales);

-- 55. Which customer made the single most expensive purchase (total amount)?
select 
c.first_name, c.last_name,s.total_amount 
from assignment.customers c 
join assignment.sales s 
on c.customer_id = s.customer_id 
order by s.total_amount desc  
limit 1;

-- 56. Which products have total sales greater than the average total sales across all products?
select 
 p.product_name,
sum(total_amount) as total_sales 
from assignment.sales s 
join assignment.products p
on s.product_id = p.product_id 
group by  p.product_name
having SUM(total_amount)>(
select avg(total_product_sales) 
from (select sum(total_amount) as total_product_sales from assignment.sales 
group by product_id ) as sub);

-- 57. Which customers registered earlier than the average registration date?
-- Average of a date column can be calculated using; SELECT TO_TIMESTAMP(AVG(EXTRACT(EPOCH FROM registration_date)))::DATE FROM assignment.customers

select
first_name,last_name,registration_date 
from assignment.customers  
where registration_date < (
SELECT TO_TIMESTAMP(AVG(EXTRACT(EPOCH FROM registration_date)))::DATE FROM assignment.customers);





-- 58. Which products have a price higher than the average price within their own category?

select  
s.product_name,s.price,s.category 
from assignment.products s
where s.price>(
select avg(s2.price)
from assignment.products s2 
where s.category =s2.category);
-- 59. Which customers have spent more than the customer with ID = 10?
select 
c.first_name,c.last_name,
sum(s.total_amount) as total_spent 
from assignment.customers c 
join assignment.sales s 
on c.customer_id = s.customer_id 
group by c.first_name,c.last_name
having SUM(s.total_amount)>(
select SUM(s.total_amount) 
from assignment.sales s
where customer_id = 10);



-- 60. Which products have total quantity sold greater than the overall average quantity sold?

select 
p.product_name, 
sum(stock_quantity) as total_quantity 
from assignment.products p 
join assignment.sales s 
on p.product_id = s.product_id 
group by p.product_name
having sum(stock_quantity) > (
select avg(quantity_sum)
from(
select sum(quantity_sum) as quantity_sum 
from assignment.sales 
group by product_id )
as inner_sub);

-- COMMON TABLE EXPRESSIONS (CTEs)

-- 61. Create an intermediate result that calculates the total amount spent by each customer,
--     then determine which customers are the top 5 highest spenders.
with CustomerSpending AS(
select  
customer_id,
sum(total_amount) as total_spent 
from assignment.sales 
group by customer_id);
select 
customer_id,
total_spent 
from CustomerSpending
order by total_spent desc 
limit 5;

-- 62. Create an intermediate result that calculates total quantity sold per product,
--     then determine which products are the top 3 most sold.
WITH product_totals AS (
    SELECT product_id, SUM(quantity_sold) as total_qty
    FROM assignment.sales
    GROUP BY product_id
)
SELECT * FROM product_totals
ORDER BY total_qty DESC
LIMIT 3;


-- 63. Create an intermediate result showing total sales per product category,
--     then determine which category generates the highest revenue.

WITH category_revenue AS (
    SELECT p.category, SUM(s.total_amount) as total_revenue
    FROM assignment.products p
    JOIN assignment.sales s ON p.product_id = s.product_id
    GROUP BY p.category
)
SELECT * FROM category_revenue
ORDER BY total_revenue DESC
LIMIT 1;

-- 64. Create an intermediate result that calculates the number of purchases per customer,
--     then identify customers who purchased more than twice.

WITH purchase_counts AS (
    SELECT customer_id, COUNT(sale_id) as num_purchases
    FROM assignment.sales
    GROUP BY customer_id
)
SELECT * FROM purchase_counts
WHERE num_purchases >2;

-- 65. Create an intermediate result that calculates the total quantity sold per product,
--     then determine which products sold more than the average quantity sold.

WITH product_sales AS (
    SELECT product_id, SUM(quantity_sold) as total_qty
    FROM assignment.sales
    GROUP BY product_id
)
SELECT * FROM product_sales
WHERE total_qty > (SELECT AVG(total_qty) FROM product_sales);

-- 66. Create an intermediate result that calculates total spending per customer,
--     then determine which customers spent more than the average spending.

WITH spending_totals AS (
    SELECT customer_id, SUM(total_amount) as total_spent
    FROM assignment.sales
    GROUP BY customer_id
)
SELECT * FROM spending_totals
WHERE total_spent > (SELECT AVG(total_spent) FROM spending_totals);

-- 67. Create an intermediate result that calculates total revenue per product,
--     then list the products ordered from highest revenue to lowest.


WITH product_revenue AS (
    SELECT 
        product_id, 
        SUM(total_amount) AS revenue
    FROM assignment.sales
    GROUP BY product_id
)
SELECT * FROM product_revenue
ORDER BY revenue DESC;
-- 68. Create an intermediate result showing monthly sales totals,
--     then determine which month had the highest revenue.


WITH monthly_sales AS (
    SELECT 
        DATE_TRUNC('month', sale_date) AS sale_month,
        SUM(total_amount) AS total_revenue
    FROM assignment.sales
    GROUP BY 1
)
SELECT * FROM monthly_sales
ORDER BY total_revenue DESC
LIMIT 1;
-- 69. Create an intermediate result that calculates the number of sales per product,
--     then determine which products were purchased by more than three customers.

WITH product_customer_counts AS (
    SELECT 
        product_id, 
        COUNT(DISTINCT customer_id) AS unique_customers
    FROM assignment.sales
    GROUP BY product_id
)
SELECT * FROM product_customer_counts
WHERE unique_customers > 3;

-- 70. Create an intermediate result showing total quantity sold per product,
--     then identify products that sold less than the average quantity sold.

WITH qty_per_product AS (
    SELECT 
        product_id, 
        SUM(quantity_sold) AS total_qty
    FROM assignment.sales
    GROUP BY product_id
)
SELECT * FROM qty_per_product
WHERE total_qty < (SELECT AVG(total_qty) FROM qty_per_product);

-- WINDOW FUNCTION QUESTIONS

-- 71. Rank customers based on the total amount they have spent.
select 
customer_id,
SUM(total_amount) as total_spent,
RANK()OVER(order by sum(total_amount) desc) as spending_rank 
from assignment.sales 
group by customer_id;

-- 72. Rank products based on total quantity sold.
select 
product_id,
sum(total_amount) as total_quantity_sold,
RANK()OVER(order by sum(total_amount) desc) as  quantity_rank 
from assignment.sales
group by product_id;


-- 73. Identify the 3rd highest spending customer.
with CustomerRanks as (
select 
customer_id, 
SUM(total_amount) as total_spent,
RANK()OVER(order by sum(total_amount) desc) as  spending_rank 
from assignment.sales
group by customer_id)
select  
customer_id,total_spent 
from CustomerRanks 
where  spending_rank  = 3;


-- 74. Identify the 2nd most expensive product.
with ProductRanks as (
select 
product_id, 
SUM(stock_quantity) as quantity_spent,
RANK()OVER(order by sum(stock_quantity) desc) as  quantity_rank 
from assignment.products 
group by product_id)
select  
product_id,quantity_spent 
from ProductRanks 
where  quantity_rank  = 2;


-- 75. Show the ranking of products within each category based on price.
with ProductRanks as (
select 
product_name,
category ,
price,
RANK()OVER(partition by category order by price desc ) as price_rank_in_category 
from assignment.products; 

-- 76. Show the ranking of customers based on the number of purchases they made.

select 
customer_id, 
count(sale_id) as total_purchases, 
RANK()OVER(order by count(sale_id) desc) as purchases_rank 
from assignment.sales
group by customer_id;


-- 77. Show the running total of sales amounts ordered by sale_date.

select 
sale_date,
total_amount,
sum(total_amount) over (order by sale_date) as running_total 
from assignment.sales;
-- 78. Show the previous sale amount for each sale ordered by sale_date.
select 
sale_date,
total_amount,
LAG(total_amount) over (order by sale_date) as previous_sales
from assignment.sales;

-- 79. Show the next sale amount for each sale ordered by sale_date.
select 
sale_date,
total_amount,
LEAD(total_amount) over (order by sale_date) as previous_sales
from assignment.sales;


-- 80. Divide customers into 4 groups based on total spending.

select 
customer_id,
sum(total_amount) as total_spending,
ntile(4)  over (order by sum(total_amount) desc)as spending_quartile 
from assignment.sales
group by customer_id;




-- =====================================================
-- ADVANCED ANALYTICAL QUESTIONS
-- =====================================================

-- 81. Which customers bought products in more than one category?
select 
s.customer_id,
count(distinct p.category) as unique_category 
from assignment.sales s
join assignment.products p 
on s.product_id = p.product_id 
group by s.customer_id 
having count(distinct p.category) > 1;

-- 82. Which customers purchased products within 7 days of registering?
select 
c.customer_id,
c.first_name,
c.last_name,
c.registration_date,
s.sale_date
from assignment.customers c
join assignment.sales s
on c.customer_id = s.customer_id 
where s.sale_date - c.registration_date <= 7
and s.sale_date >= c.registration_date;

-- 83. Which products have lower stock remaining than the average stock quantity?
select 
stock_quantity 
product_name
from assignment.products
where stock_quantity < (
select avg(stock_quantity)
from assignment.products);

-- 84. Which customers purchased the same product more than once?
select 
customer_id,
product_id,
count(*) as times_purchased  
from assignment.sales 
group by customer_id,product_id 
having count(*) > 1;


-- 85. Which product categories generated the highest total revenue?

select 
p.category,
sum(s.total_amount) as total_revenue
from assignment.sales s
join assignment.products p 
on s.product_id = p.product_id 
group by p.category 
order by total_revenue desc;

-- 86. Which products are among the top 3 most sold products?

select 
product_id,
count(*) as total_sold
from assignment.sales 
group by product_id 
order by total_sold desc 
limit 3;

-- 87. Which customers purchased the most expensive product?
select 
p.product_name,
c.first_name,c.last_name,
p.price
from assignment.customers c 
join assignment.sales s
on c.customer_id = s.customer_id 
join assignment.products p
on s.product_id = p.product_id 
where p.price = ( 
select max(price)
 from assignment.products);

-- 88. Which products were purchased by the highest number of unique customers?

select 
p.product_name,
count(distinct s.customer_id) as unique_customer_count 
from assignment.products p
join assignment.sales s
on p.product_id = s.product_id 
group by p.product_name
order by unique_customer_count desc;

-- 89. Which customers made purchases above the average sale amount?

select distinct 
c.first_name,c.last_name,
s.total_amount 
from assignment.customers c 
join assignment.sales s 
on  c.customer_id = s.customer_id 
where s.total_amount > ( 
select avg(total_amount) 
from assignment.sales);

-- 90. Which customers purchased more products than the average quantity purchased per customer?

with CustomerTotals AS( 
select  
customer_id,  
sum(stock_quantity) as total_quantity 
from assignment.sales 
group by customer_id )
select customer_id ,total_quantity 
from CustomerTotals 
where total_quantity > (select avg (total_quantity) from CustomerTotals);




-- ADVANCED WINDOW + ANALYTICAL PROBLEMS

-- 91. Which customers rank in the top 10% of spending?
with  CustomerSpending AS(
select 
customer_id,
sum(total_amount) as total_spent,
percent_rank() over(order by sum(stock_quantity)desc) as spending_percentile
from assignment.sales  
group by customer_id) 
select * from CustomerSpending 
where spending_percentile <= 0.1;

-- 92. Which products contribute to the top 50% of total revenue?
with RevenueCalc AS(
select 
product_id ,
sum(total_amount) as product_revenue,
sum(sum(total_amount) over (order by sum(total_amount )DESC) 
as running_revenue, 
sum(sum(total_amount) over () as grand_total_revenue 
from assignment.sales 
group by product_id )
select product_id,product_revenue  
from RevenueCalc
where (running_revenue /grand_total_revenue) < 0.5;

-- 93. Which customers made purchases in consecutive months?
with MonthlyPurchases AS(
select  distinct 
customer_id,
DATE_TRUNC('month',sale_date) as purchase_month
from assignment.sales),
ConsecutiveCheck AS(
select 

customer_id,
purchase_month, 
LAG(purchase_month) over (partition by customer_id order by purchase_month) as prev_month
from MonthlyPurchases)
select distinct customer_id 
from ConsecutiveCheck 
where purchase_month = prev_month  +INTERVAL'1 month';

-- 94. Which products experienced the largest difference between stock quantity and total quantity sold?
SELECT 
    p.product_name, 
    p.stock_quantity,
    SUM(stock_quantity) AS total_sold,
    (p.stock_quantity - SUM(stock_quantity)) AS stock_difference
FROM assignment.products p
JOIN assignment.sales s
ON p.product_id = s.product_id
GROUP BY p.product_name, p.stock_quantity
ORDER BY stock_difference DESC
LIMIT 1;

-- 95. Which customers have spending above the average spending of their membership tier?

WITH TierAverages AS (
    SELECT 
c.customer_id,
i.membership_tier,
SUM(total_amount) AS total_spent,
  AVG(SUM(total_amount)) OVER(PARTITION BY membership_tier) AS avg_tier_spending
  FROM assignment.sales s
  JOIN assignment.customers c ON s.customer_id = c.customer_id
  GROUP BY customer_id, i.membership_tier
)
SELECT * FROM TierAverages 
WHERE total_spent > avg_tier_spending;

-- 96. Which products have higher sales than the average sales within their category?
WITH CategorySales  AS (
SELECT 
p.product_name,
p.category,
 SUM(s.total_amount) AS product_total,
        AVG(SUM(s.total_amount)) OVER(PARTITION BY p.category) AS avg_category_sales
    FROM assignment.products p 
    JOIN assignment.sales s
    ON p.product_id = s.product_id
    GROUP by p.product_name,p.category)
SELECT * FROM CategorySales 
WHERE  product_total> avg_category_sales; 


-- 97. Which customer made the largest single purchase relative to their total spending?
with CustomerSpending AS( 
select 
customer_id,
total_amount as single_purchase_amount,
SUM(total_amount) over(partition by customer_id) as 
total_customer_spending 
from assignment.sales) 
select 
customer_id,
single_purchase_amount,
total_customer_spending,
(single_purchase_amount/total_customer_spending * 100)as purchase_percentage  
from  CustomerSpending 
order by  purchase_percentage desc  
limit 1;

-- 98. Which products rank among the top 3 most sold products within each category?

with CategoryRanks AS(
select 
p.product_name,
p.category,
count(s.sale_id)as times_sold,
dense_rank() over (partition by p.category order by count(s.sale_id) desc) as rank_in_category 
from assignment.products p
join assignment.sales s 
on p.product_id = s.product_id 
group by p.category,p.product_name)
select * from CategoryRanks
where rank_in_category <= 3;

-- 99. Which customers are tied for the highest total spending?

with CustomerSpending AS(
select 
customer_id,
sum(total_amount)as total_spent,
RANK() over ( order by sum(total_amount)desc) as rank_in_total_spendings
from assignment.sales 
group by customer_id)
select total_spent, customer_id
from CustomerSpending 
where  rank_in_total_spendings = 1;


-- 100. Which products generated sales every year present in the dataset?
select 
product_id
from assignment.sales 
group by product_id
having count(distinct date_part('year',sale_date)) = (
select count(distinct date_part('year',sale_date)) 
from assignment.sales);

-- 101. Update the products table to assign a price_category as Expensive (price > 1000), Moderate (price between 500 and 1000), or Affordable (price < 500) using CASE WHEN
select 
first_name,
last_name,
email 
from assignment.customers;
-- 102. Update the customers table to assign a customer_level based on total spending as VIP (>20000), Regular (10000–20000), or New (<10000) using CASE WHEN
select * from assignment.customers 
where  registration_date> '2024-01-01';
-- 103. Update the products table to assign a stock_status as Low Stock or Sufficient Stock based on stock_quantity using CASE WHEN
select  * from assignment.products 
order by price desc;
-- 104. Display each customer’s registration year from the registration_date
select 
customer_id,
first_name,last_name,
extract(year from registration_date) as registration_year 
from assignment.customers;

-- 105. Count how many customers registered in each year
select 
extract(year from registration_date) as registration_year,
count(*) as total_registrations 
from assignment.customers 
group by registration_year 
order by registration_year;


-- 106. Find the total sales amount for each month
select  
DATE_TRUNC('month',sale_date) as sale_month,
sum(total_amount) as monthly_revenue 
from assignment.sales 
group by sale_month 
order by sale_month;

-- 107. Show all sales made in the year 2023
select * from assignment.sales
where extract(year from sale_date)= 2023;

---for 2024
select * from assignment.sales
where extract(year from sale_date)= 2024;


-- 108. Find the total sales amount for each year
select 
extract(year from sale_date) as sale_year,
sum(total_amount) as yearly_revenue 
from assignment.sales  
group by sale_year
order by sale_year;

-- 109. Calculate the number of days each customer has been registered (from registration_date to current date)

select 
customer_id,
first_name,last_name, 
CURRENT_DATE - registration_date as days_since_registration 
from assignment.customers;
-- 110. Display each sale and extract the year and month from the sale date
select 
sale_id,
sale_date,
extract(year from sale_date) as sale_year,
extract(month from sale_date) as sale_month
from assignment.sales;


-- 111. Display each customer’s email and replace null values with 'No Email Provided' using COALESCE

select 
first_name,last_name,
COALESCE(email,'No Email Provided') as customer_email 
from assignment.customers;
-- 112. Find customers who do not have an email address

select * from assignment.customers 
where email is null;

--who have emails
select * from assignment.customers 
where email is not null;

-- 113. Find products that have never been sold using a subquery
select
product_id,
product_name,
category
from assignment.products 
where product_id not IN(
select distinct product_id
from assignment.sales);


--who have sold using a subquery 
select
product_id,
product_name,
category
from assignment.products 
where product_id  IN(
select distinct product_id
from assignment.sales);



-- 114. Find customers who have not made any purchases using a subquery
select
customer_id,
first_name,
last_name
email
from assignment.customers
where customer_id not IN(
select distinct customer_id
from assignment.sales);
--who have made purchases with a subquery
select
customer_id,
first_name,
last_name
email
from assignment.customers
where customer_id  IN(
select distinct customer_id
from assignment.sales);

-- 115. Update the products table to assign a price_category (Premium, Standard, Budget) based on price using CASE WHEN
update assignment.products 
set price_category = case 
	when price >= 500 then 'Premium'
	when price >= 100 then 'Standard'
	else 'Budget' 
	end;



-- 116. Create a PostgreSQL function/procedure that takes a minimum revenue as input and returns all products whose total sales exceed that value
CREATE OR REPLACE FUNCTION get_high_revenue_products(min_rev NUMERIC)
RETURNS TABLE (
    product_id INT, 
    product_name TEXT, 
    total_revenue NUMERIC
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        p.product_id, 
        p.product_name, 
        SUM(s.quantity * s.unit_price) AS total_revenue
    FROM assignment.products p
    JOIN assignment.sales s ON p.product_id = s.product_id
    GROUP BY p.product_id, p.product_name
    HAVING SUM(s.quantity * s.unit_price) > min_rev;
END;
$$ LANGUAGE plpgsql;
SELECT * FROM get_high_revenue_products(1000);


-- To test it, run:
-- SELECT * FROM get_high_revenue_products(1000);

-- 117. Create a PostgreSQL function/procedure that takes a customer_id as input and returns the total amount spent by that customer

CREATE OR REPLACE FUNCTION get_customer_spending(cid int)
RETURNS numeric as $$
declare 
 total_spent NUMERIC;
select sum(total_amount)into total_spent 
from assignment.sales 
where customer id = cid;
end;
$$ language plpgsql;
-- 118. Create a PostgreSQL function/procedure that takes a start_date and end_date as input and returns the number of orders made within that date range
CREATE OR REPLACE FUNCTION count_orders_in_range(start_date DATE,end_date DATE)
returns INTEGER as $$
declare 
order_count INTEGER;
begin
	select COUNT(*) into order_count
	from assignment.sales 
	where sale_date between start_date and end_date;
return order_count;
end;
$$ language plpgsql;



-- 119. Create a PostgreSQL stored procedure that inserts a new record into the sales table 
CREATE OR REPLACE FUNCTION insert_new_table(
p_sale_id int,
p_customer_id int,
p_product_id int,
p_sale_date DATE,
p_total_amount numeric)
as $$ 
begin 
	select 
	insert into assignment.sales(
	sale_id,
	customer_id,
	product_id,
	sale_date,
	total_amount)
	values
	p_sale_id,
p_customer_id,
p_product_id,
p_sale_date,
p_total_amount);
insert_new_sale(300,12,8,2, '2026-04-26',100.00);

end;
	$$ language plpgsql;

-- 120. Create an index on the product_id column in the sales table to improve join performance
create index idx_sales_product_id  
on assignment.sales(product_id);


-- 121. Create an index on the registration_date column in the customers table to improve filtering by date

create index idx_customers_registration_date 
on assignment.customers(registration_date);
-- 122. Write a transaction that inserts a new sale using sale_id, customer_id, product_id, quantity_sold, sale_date, and total_amount, then updates the corresponding product stock_quantity, ensuring both operations succeed or fail together

-- 123. Write a transaction that updates a customer’s email and rolls back the change if the email is invalid
BEGIN; 
UPDATE assignment.customers 
SET email = 'invalid_email_format' 
WHERE customer_id = 14;
-- We check if the email we just set is valid. 
-- If it's invalid, we ROLLBACK.
DO $$
BEGIN
    IF EXISTS (
        SELECT 1 FROM assignment.customers 
        WHERE customer_id = 16 AND email NOT LIKE '%@%'
    ) THEN
        RAISE NOTICE 'Invalid email detected! Rolling back changes.';
        ROLLBACK;
    ELSE
        COMMIT;
    END IF;
END $$;

-- 124. Create a view that shows total revenue per product
create or  replace  view assignment.view_product_revenue as
SELECT 
    p.product_id, 
    p.product_name, 
    SUM(s.quantity_sold * s.unit_price) AS total_revenue
FROM assignment.products p
JOIN assignment.sales s
ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name;


select * from  assignment.view_product_revenue 
ORDER BY total_revenue DESC;


-- 125. Create a view that shows each customer and their total spending
create or  replace  view assignment.customer_spending_summary as 
select 
c.customer_id,
c.first_name,
c.last_name,
sum(s.total_amount) as total_spent 
from assignment.customers c
join assignment.sales s 
on c.customer_id =s.customer_id 
group by c.customer_id,c.first_name,c.last_name;

select * from assignment.customer_spending_summary
order by total_spent desc;

-- 126. Use UNION to combine a list of all customer first names and product names into a single column
select  
first_name as combined_list 
from assignment.customers 
union 
select product_name
from assignment.products;

-- 127. Use INTERSECT to find values that appear in both a list of customer IDs and a list of customer IDs who made purchases
select  
customer_id
from assignment.customers 
intersect 
select customer_id 
from assignment.sales;
-- 128. Perform an anti-join to find products that have never been sold using LEFT JOIN
select 
p.product_id,
p.product_name 
from assignment.products p
left join assignment.sales s
on p.product_id = s.product_id 
where s.product_id is null;



-- 129. Use NOT EXISTS to find customers who have not made any purchases

select 
customer_id,
first_name,
last_name
from assignment.customers c
where not exists(
select 1 
from assignment.sales s
where s.customer_id = c.customer_id);

-- 130. Cast the price column to an integer and display it alongside the original price

select 
price as original_price,
CAST(price as integer) as integer_price 
from assignment.products ;
-- 131. Convert registration_date to text format and display it in 'YYYY-MM' format
 select 
 registration_date,
 TO_CHAR(registration_date, 'YYYY-MM') as formatted_month
 from assignment.customers;
-- 132. The following query returns an error due to improper GROUP BY usage. Identify and fix the issue

SELECT 
p.product_id,
p.product_name, 
SUM(s.total_amount) 
FROM assignment.sales s
join assignment.products p
on s.product_id = p.product_id
GROUP BY p.product_id,p.product_name;
 
-- 133. The following query incorrectly filters aggregated results using WHERE. Identify and correct it

SELECT 
product_id, 
SUM(total_amount) 
FROM  assignment.sales
GROUP BY product_id
having SUM(total_amount) > 1000;

-- 134. The following query returns incorrect results because it uses the wrong join condition. Identify and fix it

SELECT * FROM assignment.sales 
where product_id in(
select product_id
from assignment.products 
where price_category  = 'Standard');

-- 135. Replace NULL email values with 'No Email Provided' using COALESCE if any
select  
customer_id,
coalesce(email,'No Email Provided') as clean_email 
from assignment.customers;

-- 136. Trim any leading or trailing spaces from customer first names if any
update 
assignment.customers 
set first_name = TRIM(first_name);

-- 137. Convert all customer emails to lowercase if any
update assignment.customers 
set email = LOWER(email);

-- 138. Replace empty strings in phone numbers with NULL if any
update assignment.customers 
set phone_number=null
where phone_number= '';

-- 139. Extract the year from registration_date and handle any NULL dates gracefully if any
select 
customer_id,
COALESCE(extract(year from registration_date)::TEXT,'Unknown Year') as reg_year 
from assignment.customers;



