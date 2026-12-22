use employees;
#Q1.Display the first name, last name and hire date of the 10 most recently hired employees.
select first_name,last_name,hire_date
from employees
order by hire_date desc limit 10;
#Q2.Find the number of male and female employees in each department. Display department name, gender and employee count.
select d.dept_name,count(e.emp_no),e.gender
from employees e
inner join dept_emp de
on e.emp_no = de.emp_no
inner join departments d 
on de.dept_no = d.dept_no
where de.to_date = '9999-01-01'
group by d.dept_name,e.gender;
#Q3.Find employees whose current salary is greater than ₹80,000. Display employee number and salary. 
select emp_no,salary
from salaries 
where salary > 80000
and to_date = '9999-01-01';
#Q4.Display the highest salary earned by each employee using a window function. 
select emp_no,salary,
max(salary) over(partition by emp_no) highest_salary
from salaries; 
#Q5.Find departments that currently have more than 10,000 employees?
select dept_no,count(emp_no) as total_emp
from dept_emp
where to_date = '9999-01-01'
group by dept_no
having total_emp > 10000;
#Q6.Create a stored procedure named get_employee_by_gender that accepts gender as an IN parameter and displays employees of that gender.
delimiter //
create procedure get_employee_by_gender(
   in p_gender char(1) 
)
begin 
    select * from employees
    where gender = p_gender;
end //
delimiter ;
call get_employee_by_gender('F');
#Q7.Create a stored procedure named get_department_count that returns the total number of departments using an OUT parameter. 
delimiter //
create procedure get_department_count(
    out total_count int
)
begin 
    select count(*) 
    into total_count
    from departments;
end //
delimiter ;
call get_department_count(@total);
select @total;
#Q8.Find employees who have never been assigned to any department.
select e.emp_no,d.dept_no
from employees e
left join dept_emp d
on d.emp_no = e.emp_no
where d.emp_no is null;
#Q9.Display employee number, salary and salary category using CASE:
-- Salary above 80,000 → High
-- Salary between 50,000 and 80,000 → Medium
-- Salary below 50,000 → Low
select 
emp_no,salary,
case 
when salary > 80000 then 'High'
when salary between 50000 and 80000 then 'Medium'
else 'Low'
end as salary_status
from salaries;
#Q10.Find the average current salary of the company.
select avg(salary) as current_salary
from salaries
where to_date = '9999-01-01';