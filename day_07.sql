#Q1.Display the first name, last name and hire date of the 15 employees who joined earliest. 
select first_name,last_name,hire_date 
from employees 
order by hire_date  limit 15;
#Q2.Find the total current salary expenditure for each department. Display department name and total salary. 
select d.dept_name,sum(s.salary) as total_salary
from salaries s
inner join dept_emp de
on s.emp_no = de.emp_no
inner join departments d
on de.dept_no = d.dept_no
where s.to_date = '9999-01-01'
group by d.dept_name;
#Q3.Find employees whose current salary is greater than the company's average current salary. 
select emp_no,salary
from salaries
where to_date = '9999-01-01'
and salary >(
select avg(salary) from 
salaries
where to_date = '9999-01-01');
#Q4.Display employee number, current salary and salary rank using DENSE_RANK(), with the highest salary ranked first. 
select emp_no,salary, 
dense_rank() over(order by salary desc) as rank_abc
from salaries
where to_date ='9999-01-01';
#Q5.Find departments having an average current salary greater than ₹70,000.
select d.dept_name,avg(s.salary) as avg_salary
from salaries s
inner join dept_emp de
on s.emp_no = de.emp_no
inner join departments d
on de.dept_no = d.dept_no
where s.to_date = '9999-01-01'
group by d.dept_name
having avg_salary > 70000;
#Q6.Create a stored procedure named get_employee_details that accepts an employee number as an 
#IN parameter and displays their first name, last name and gender.
delimiter //
create procedure get_employee_details(
   in p_emp_no int
)
begin 
   select first_name,last_name,gender 
   from employees 
   where emp_no = p_emp_no ;
end //
delimiter ;
call get_employee_details(10001);
#Q7.Create a stored function named calculate_monthly_bonus that accepts salary as input and returns 5% of that salary.
delimiter //
create function calculate_monthly_bonus(
     salary int
)
returns decimal(10,2)
deterministic
begin
     return salary *0.05;
end //
delimiter ;
select calculate_monthly_bonus(500000) as bonus;
#Q8.Find employees who are currently not assigned to any department.
select e.emp_no,d.dept_no
from employees e
left join dept_emp d
on d.emp_no = e.emp_no
where d.emp_no is null;
#Q9.Display employee number, current salary and salary category using your salary_category() function.
select emp_no,salary,
salary_category(salary) as salary_status
from salaries
where to_date = '9999-01-01';
#Q10.Find the number of employees hired in each year. Display hire year and employee count.
select count(emp_no) as total_count
,year(hire_date) as hire_year
from employees
group by hire_year;
