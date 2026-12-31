use analyst_sql_practice;
select customer_id,
product_name,quantity,
unit_price,count(*) as total_count
from dirtysales 
group by 
customer_id,product_name,
quantity,unit_price 
having count(*) > 1;

-- Removing Duplicate 
-- Adding a unique row ID
alter table dirtysales 
add column row_id int auto_increment primary key first;

select * from dirtysales;
-- Identify which duplicate rows to remove 
select * from (
select * ,
row_number() over(
 partition by 
 transaction_id,
 customer_name, email,
 product_name,category,
 quantity,unit_price,
 order_date,city,payment_status
 order by row_id
) as row_num
from dirtysales
)as ranked
where row_num > 1;
-- Delete the extra duplicate 
delete from dirtysales 
where row_id in(
select row_id from(
select row_id,
row_number() over(
 partition by 
 transaction_id,customer_id,
 customer_name,email,
 product_name,category,
 quantity,unit_price,
 order_date,city,
 payment_status
 order by row_id)
 as row_num
 from dirtysales
)as ranked
 where row_num>1);
 
-- Identify inconsistent text values
-- Find the different city values
select distinct city 
from dirtysales
order by city; 

-- check inconsistent payment status 



-- Find values with extra spaces 
select payment_status ,
trim(payment_status) as cleaned_status 
from dirtysales 
where payment_status <> trim(payment_status);

-- Remove extra spaces
update dirtysales 
set payment_status = trim(payment_status)
where row_id >0
and payment_status <> trim(payment_status);

-- 
update dirtysales 
set payment_status = trim(payment_status)
where row_id in(
select row_id 
from(
select row_id
from dirtysales
where payment_status <> trim(payment_status))
as temp);

-- Standardize capitalization
select * from dirtysales 
where lower(payment_status) = 'paid';

-- Standardize Paid
update dirtysales
set payment_status = 'Paid'
where row_id > 0
and lower(payment_status) = 'paid';

-- Identify blank and Null values 
select row_id,payment_status,
case
    when payment_status is null then 'NULL'
    when payment_status = '' then 'EMPTY STRING'
    when trim(payment_status) = '' then 'ONLY SPACES'
end as issue_type
from dirtysales
where payment_status is null
or trim(payment_status) = '';

-- Replace empty string with NULL
update dirtysales
set payment_status = null
where row_id = 45;

-- 
select row_id,payment_status
from dirtysales
where payment_status is null;

-- Verify NULL
select row_id,
case
    when payment_status is null then 'NULL VALUE'
    else 'NOT NULL'
end as status_check
from dirtysales
where row_id = 45;

-- Replace NULL while displaying data 
select row_id,
coalesce(payment_status, 'Unknown')as payment_status
from dirtysales
where row_id = 45;

-- Q1. Display all records where payment_status is NULL.
select * from dirtysales
where payment_status is Null;

-- Q2. Display payment_status, replacing NULL with 'Not Provided'.
select *,
coalesce(payment_status,'Not Provided')as cleaned_status
from dirtysales;

-- Q3. Count how many records have NULL payment status.
select count(*)
from dirtysales 
where payment_status is null;

-- Q1.Display all records where payment_status is NOT NULL.
select * 
from dirtysales 
where payment_status is not null;

-- Q2.Display all records and replace NULL customer_name values with 'Unknown Customer'. 
select *,
coalesce(customer_name,'Unknown Customer') as cleaned_name
from dirtysales;

-- Q3.Count how many records have NULL values in the customer_name column.
select count(*)
from dirtysales 
where customer_name is null;

-- Find different customer-name formate
select distinct customer_name
from dirtysales
order by customer_name;

-- Find problematic customer name
select row_id,customer_name,
case
	when customer_name is null then 'NULL'
    when trim(customer_name) = '' then 'EMPTY OR ONLY SPACES'
    when customer_name <> trim(customer_name) then 'EXTRA SPACES'
end as issue_type
from dirtysales 
where customer_name is null
or trim(customer_name)=''
or customer_name <> trim(customer_name);

-- Remove extra spaces from customer names 
update dirtysales
set customer_name = trim(customer_name)
where row_id > 0
and customer_name <> trim(customer_name);

-- Verfiy 
select row_id,customer_name
from dirtysales 
where row_id = 17;

-- Connvert blank customer names into NULL
update dirtysales 
set customer_name = null
where row_id in (3,37);

-- Verfiy
select row_id,
case
    when customer_name is null then 'NULL VALUE'
    else 'NOT NULL'
end as name_status
from dirtysales 
where row_id in (3,37);

-- Standardize capitalization of customer names 
select distinct customer_name
from dirtysales 
where customer_name is not null 
order by customer_name;

update dirtysales
set payment_status = 'Paid'
where row_id > 0
and lower(payment_status) = 'paid';


-- Q1. Display all customer names in uppercase without changing the original table. 
select upper(customer_name)
from dirtysales;
-- Q2. Display all customer names in lowercase and remove extra spaces.
select trim(lower(customer_name)) as cleaned_name
from dirtysales;
-- Q3. Count the number of unique customer names, excluding NULL values.
select count(distinct customer_name)
from dirtysales 
where customer_name is not null;

-- Duplicate record 
-- Find duplicate transaction IDs
select transaction_id,count(*) as total_count
from dirtysales
group by transaction_id
having count(*) > 1;

-- Display all records having duplicate transaction IDs
select * from dirtysales
where transaction_id in(
select transaction_id 
from dirtysales 
group by transaction_id
having count(*) > 1);

-- Count how many transaction IDs are duplicated
select count(*) as duplicate_id_count
from(
select transaction_id 
from dirtysales 
group by transaction_id 
having count(*) > 1) as duplicates;

-- Find exact duplicate records
select transaction_id,customer_id,
customer_name,email,product_name,
category,quantity,unit_price,
order_date,city,payment_status,
count(*) as total_count
from dirtysales 
group by transaction_id,customer_id,
customer_name,email,product_name,
category,quantity,unit_price,
order_date,city,payment_status
having count(*) > 1;

-- Identify duplicate rows using ROW_NUMBER()
select * from(
select *,row_number() over(
  partition by transaction_id
  order by customer_id)as row_num
  from dirtysales) as ranked
where row_num > 1;

-- Find duplicate customer-product combinations
select customer_id,product_name,
count(*) as total_count
from dirtysales
group by customer_id,product_name
having count(*) > 1;

-- Find duplicate records using a self JOIN
select a.transaction_id,a.customer_id,
a.product_name,a.quantity
from dirtysales a 
join dirtysales b
on a.transaction_id = b.transaction_id
and a.customer_id = b.customer_id
and a.product_name = b.product_name
and a.quantity = b.quantity
and a.order_date = b.order_date
and a.payment_status = b.payment_status 
and a.unit_price = b.unit_price
and a.email = b.email
and a.city = b.city 
and a.category = b.category
and a.customer_name = b.customer_name;

-- Removing duplicate records safely
create table dirtysales_backup as 
select * from dirtysales;

describe dirtysales;
alter table dirtysales
add column row_id int auto_increment primary key first;
delete d1
from dirtysales d1
join dirtysales d2
on d1.transaction_id <=> d2.transaction_id
and d1.customer_id <=> d2.customer_id
and d1.customer_name <=> d2.customer_name
and d1.email <=> d2.email
and d1.product_name <=> d2.product_name
and d1.category <=> d2.category
and d1.quantity <=> d2.quantity
and d1.unit_price <=> d2.unit_price
and d1.order_date <=> d2.order_date
and d1.city <=> d2.city
and d1.payment_status <=> d2.payment_status
and d1.row_id > d2.row_id;