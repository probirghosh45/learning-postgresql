create database ecommerce

-- create table create_table

create table products(
  product_id serial primary key,
  product_code integer unique,
  product_name varchar(50) not null,
  product_description text,
  price numeric (10,2) check (price > 0),
  discount_price real ,
  stock integer check (stock > 0),
  is_available boolean default true
)


-- select max (price) from products 
-- select min (price) from products
-- select avg(price) from products

select max(price) as max_price,min(price) as min_price,avg(price) avg_price from products;

select sum(price) as total_price from products;

select count(*) from products;


create table employe (
  id serial,
  name varchar(100),
  age int
)

  -- rename table
alter table employe
rename to
employees;

-- add a column
alter table 
  employees
add column 
   email varchar(50)

-- drop a column

alter table
 employees
drop column
  email;

-- Renaming a column
alter table employees
 rename column name to user_name
 
-- Modifing constraint
-- alter table 
--   employees  
-- alter column 
--   user_name 
--   type varchar(50)

alter table employees
alter column email set not null

-- drop constant
alter table employees
alter column email drop not null 

-- select default value
insert into employees(user_name,age) values ('probir4',75)
alter table employees
alter column email set default 'pk2@mail.com'


 alter table  

-- add constraint table level

alter table employees 
  add constraint unique_employee_email unique(email)

  select
  *
from
  customers;

select
  *
from
  products;

-- Group By
select
  is_available,
  count(*) as total_products
from
  products
group by
  is_available;

-- group by with sum
select
  is_available,
  sum(stock) as total_stock
from
  products
group by
  is_available
  -- Having 
select
  is_available,
  sum(stock) as total_stock
from
  products
group by
  is_available
having
  sum(stock) > 50;

-- foreign_key
create table
  users (
    user_id serial primary key,
    full_name varchar(100) not null,
    email varchar(100),
    city varchar(50),
    created_date date
  )
create table
  orders (
    order_id serial primary key,
    user_id integer references users (user_id),
    order_amount numeric(10, 2),
    oder_date date,
    order_status varchar(20)
  )
  -- insert data 
INSERT INTO
  users (full_name, email, city, created_date)
VALUES
  (
    'Rahim Uddin',
    'rahim@gmail.com',
    'Dhaka',
    '2024-01-10'
  ),
  (
    'Karim Ahmed',
    'karim@gmail.com',
    'Chattogram',
    '2024-01-12'
  ),
  (
    'Sadia Islam',
    'sadia@gmail.com',
    'Dhaka',
    '2024-01-15'
  ),
  (
    'Nusrat Jahan',
    'nusrat@gmail.com',
    'Rajshahi',
    '2024-01-18'
  ),
  (
    'Tanvir Hasan',
    'tanvir@gmail.com',
    'Sylhet',
    '2024-01-20'
  ),
  (
    'Mehedi Hasan',
    'mehedi@gmail.com',
    'Khulna',
    '2024-01-22'
  ),
  (
    'Farhana Akter',
    'farhana@gmail.com',
    'Barishal',
    '2024-01-25'
  ),
  (
    'Imran Hossain',
    'imran@gmail.com',
    'Rangpur',
    '2024-01-27'
  ),
  (
    'Shila Begum',
    'shila@gmail.com',
    'Mymensingh',
    '2024-01-28'
  ),
  (
    'Arif Khan',
    'arif@gmail.com',
    'Dhaka',
    '2024-01-30'
  );

select * from users;

INSERT INTO
  orders (user_id, order_amount, oder_date, order_status)
VALUES
  (1, 1200.50, '2024-02-01', 'pending'),
  (2, 2500.00, '2024-02-02', 'completed'),
  (3, 800.75, '2024-02-03', 'completed'),
  (1, 1500.00, '2024-02-04', 'cancelled'),
  (4, 3000.00, '2024-02-05', 'pending'),
  (5, 450.25, '2024-02-06', 'completed'),
  (6, 2200.00, '2024-02-07', 'completed'),
  (7, 1750.80, '2024-02-08', 'pending'),
  (8, 999.99, '2024-02-09', 'completed'),
  (9, 5000.00, '2024-02-10', 'pending');

select * from orders;

--- inner joint
select users.full_name,orders.order_amount,orders.order_status
from users
inner join orders
on users.user_id = orders.user_id;

--- Left join
select users.full_name,orders.order_amount,orders.order_status
from orders
left join users
on users.user_id = orders.user_id;

-- Right Join
select users.full_name,orders.order_amount,orders.order_status
from orders
right join users
on users.user_id = orders.user_id;

-- Full Join
select users.full_name,orders.order_amount,orders.order_status
from users
full join orders
on users.user_id = orders.user_id;

-- Cross Join
select users.full_name,orders.order_amount,orders.order_status
from users
cross join orders;


-- Natural Join
select users.full_name,orders.order_amount,orders.order_status
from users
natural join orders

-- Subqueries 
select order_id,order_amount 
from orders
where order_amount > (
  select avg(order_amount) from orders 
)



select distinct is_available from products

-- select * from products where is_available=true
  
select * from products where is_available=false
  
select * from products where price>8000 and is_available=true;

select * from products where price>3000 or is_available=false;

select * from products  where not is_available 

- alter table products 
-- rename to products_items

-- alter table products_items
-- rename to products
  
alter table products
add column total_price integer check (total_price > 0);

alter table products
drop column total_price


alter table products
alter column total_price type numeric(5,2)


alter table products
add constraint total_price check (total_price > 100);


INSERT INTO products
(product_code, product_name, product_description, price, discount_price, stock, is_available)
VALUES
(1001, 'Wireless Mouse', 'Ergonomic wireless mouse', 1200.00, 999.99, 50, true),
(1002, 'Mechanical Keyboard', 'RGB mechanical keyboard', 4500.00, 3999.00, 30, true),
(1003, 'USB-C Charger', 'Fast charging USB-C charger', 1800.00, 1500.00, 40, true),
(1004, 'Laptop Stand', 'Adjustable aluminum laptop stand', 2500.00, 2200.00, 25, true),
(1005, 'Bluetooth Speaker', 'Portable bluetooth speaker', 3200.00, 2799.00, 20, true),

(1006, 'Noise Cancelling Headphones', 'Over-ear noise cancelling headphones', 8500.00, 7999.00, 15, true),
(1007, 'Webcam HD', '1080p HD webcam', 2900.00, 2499.00, 35, true),
(1008, 'External Hard Drive', '1TB external hard drive', 6200.00, 5799.00, 18, true),
(1009, 'Smart Watch', 'Fitness tracking smart watch', 9800.00, 8999.00, 22, true),
(1010, 'Phone Tripod', 'Flexible mobile tripod stand', 900.00, 750.00, 60, true),

(1011, 'Gaming Mouse Pad', 'Large RGB gaming mouse pad', 1500.00, 1299.00, 45, true),
(1012, 'Power Bank 20000mAh', 'High capacity power bank', 3500.00, 3199.00, 28, true),
(1013, 'Wireless Earbuds', 'Noise isolation wireless earbuds', 4200.00, 3799.00, 32, true),
(1014, 'Monitor 24 inch', 'Full HD LED monitor', 16500.00, 15499.00, 12, true),
(1015, 'Desk Lamp', 'LED desk lamp with brightness control', 2100.00, 1899.00, 40, true),

(1016, 'Router Dual Band', 'High speed dual band router', 5400.00, 4999.00, 17, true),
(1017, 'Keyboard Cover', 'Silicone keyboard protection cover', 500.00, 399.00, 80, true),
(1018, 'Laptop Backpack', 'Water resistant laptop backpack', 3800.00, 3499.00, 26, true),
(1019, 'HDMI Cable', 'High speed HDMI cable 2m', 700.00, 550.00, 100, true),
(1020, 'Graphics Tablet', 'Drawing tablet for designers', 7200.00, 6799.00, 10, false);

select * from products;

select product_code,product_name,price,stock from products;





