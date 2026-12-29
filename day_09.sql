use employees;

show databases;
select * from employees; 


explain
select * from
employees 
where emp_no = 10001;
explain
select *
from employees
where first_name = 'Georgi';
explain
select *
from employees
where gender = 'F';

explain
select *
from employees
where emp_no > 10010;

explain
select *
from employees
where emp_no between 10010 and 10050;

select 1;
-- INDEX
show index from employees;

-- create an index:
create index idx_gender
on employees(gender);

explain
select *
from employees
where gender = 'F';
explain
select *
from employees
where emp_no = 10001;


select count(*) 
from employees;





show tables;
select emp_no
from employees
limit 1;


show full processlist;


#index

create index idx_gender_hiredate
on employees(gender, hire_date);

use studnet;
create table employees_demo(
emp_id int primary key,
emp_name varchar(50),
salary int);

create index idx_emp_name
on employees_demo(emp_name);

show index from employees_demo;

--  To delete primary key index
alter table employees_demo
drop primary key;

explain
select emp_id, emp_name
from employees_demo
where emp_name = 'Pranali';