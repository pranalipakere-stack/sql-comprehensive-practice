use employees;
-- Data Cleaning 
-- To indentifying missing employees gender
select * from employees
where gender is null;

-- To count missing gender values
select count(*) as missing_gender
from employees
where gender is null;

-- To check missing values across multiple columns
 select 
    sum(case when first_name is null 
    then 1 else 0 end) as missing_first_name,
    sum(case when  last_name is null 
    then 1 else 0 end) as missing_last_name,
    sum(case when hire_date is null 
    then 1 else 0 end) as missing_hire_date
from employees;

-- Q1.Write a query to find employees whose first_name is NULL. 
select * from employees 
where first_name is null;
-- Q2. Write a query to count employees whose last_name is NULL.
select count(*) as missing_last_name
from employees 
where last_name is null;
-- using another table 
-- Q1. Find all records where customer_name is NULL. 
select * from dirtysales 
where customer_name is null
or customer_name = '';
-- Q2. Count how many records have missing customer_name.
select count(*) as total_count
from dirtysales
where customer_name is null
or customer_name = '';
-- Q3. Find records where email is either NULL or an empty string.
select * from dirtysales 
where email is null or email = '';
-- Q4. Find all records in dirtysales where customer_name contains only spaces. 
select * from dirtysales 
where trim(customer_name) = ''; 