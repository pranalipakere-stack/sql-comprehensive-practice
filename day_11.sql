use employees;
#create a view From the salaries table, include only records where salary is greater than 80,000.
create view high_salary_employees as
select emp_no,salary
from salaries
where salary > 80000;

#access view
select * from high_salary_employees;

#How would you display only emp_no and salary from this view where salary is greater than 90,000?
create or replace view high_salary_employees as
select emp_no,salary
from salaries
where salary > 90000;

#Write the SQL command to delete only this view without affecting the salaries table.
drop view high_salary_employees;

#create a view From the employees table, include only female employees (gender = 'F').
create view female_employees as 
select emp_no,first_name,
last_name,gender 
from employees
where gender ="F";
#Create a stored procedure named get_employee_names that displays:
delimiter //
create procedure get_employee_names()
begin
    select emp_no,first_name,last_name
    from employees;
end //
delimiter ;
#Create a procedure named get_employee_salary that:
-- Accepts an employee number using an IN parameter.
-- Displays that employee's salary records from the salaries table.
delimiter //
create procedure get_employee_salary(
in p_emp_no int
)
begin 
    select emp_no,salary
    from salaries
    where emp_no = p_emp_no
    order by from_date desc limit 1;
end //
delimiter ;
#
call get_employee_salary(10001);

delimiter //

create procedure get_total_employees(
    out total_count int
)
begin
    select count(*)
    into total_count
    from employees;
end //

delimiter ;

call get_total_employees(@total);
select @total;




delimiter //
create procedure increase_value(
    inout num int
)
begin
    set num = num + 10;
end //

delimiter ;
set @value = 20;

call increase_value(@value);

select @value;



#stored function 
delimiter //
create function bonus_sal(
    salary int
)
returns decimal(10,2)
deterministic 
begin 
     return salary *0.10;
end //
delimiter ;

select bonus_sal(60000) as bonus;


delimiter //
create function emp_age(
    birth_date date
)
returns int 
not deterministic
no sql
begin 
return timestampdiff(year, birth_date, curdate());
end //
delimiter ;
select emp_age('2000-05-15') as employee_age;
drop function if exists emp_age;


delimiter //
create function get_employee_salary(
   p_emp_no int
)
returns int
reads sql data
begin 
declare v_salary int;
select salary 
into v_salary
from salaries 
where emp_no = p_emp_no
and to_date = '9999-01-01';
return v_salary;
end //
delimiter ;
select get_employee_salary(10001) as current_salary;

delimiter //
create function get_annual_salary(
  p_emp_no int
)
returns int
reads sql data
begin 
declare a_salary  int;
select salary 
into a_salary
from salaries
where emp_no = p_emp_no
and to_date = '9999-01-01';
return a_salary * 12;
end //
delimiter ;

select get_annual_salary(10001) as annual_salary;

delimiter //
create function get_employee_salary(
   p_emp_no int
)
returns int
reads sql data
begin 
declare v_salary int;
select salary 
into v_salary
from salaries 
where emp_no = p_emp_no
and to_date = '9999-01-01';
return ifnull(v_salary,0);
end //
delimiter ;

delimiter //
create function salary_category(
   p_salary int
)
returns varchar(10)
deterministic
no sql
begin
    if p_salary > 80000 then
       return 'High';
    elseif p_salary >=50000 then
       return 'Medium';
	else 
        return 'Low';
	end if;
end //
delimiter ;

select salary_category(90000);
select salary_category(60000);
select salary_category(30000);


select emp_no,salary,
salary_category(salary) as salary_status
from salaries 
where to_date = '9999-01-01';


