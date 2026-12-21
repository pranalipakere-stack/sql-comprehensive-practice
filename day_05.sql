use employees;
#Q1.Display the first name, last name and hire date of employees hired between 1995 and 2000.
select * from employees;
select first_name,last_name,hire_date 
from employees 
where hire_date between '1995-01-01' and '2000-21-31';
#Q2.Find the total number of employees in each department. Display department name and employee count.
select d.dept_name,count(e.emp_no) as total_count
from employees e
inner join dept_emp de
on e.emp_no = de.emp_no
inner join departments d
on de.dept_no = d.dept_no
group by d.dept_name;
#Q3.Find the top 3 highest salaries from the salaries table without using LIMIT.
select distinct salary
from salaries s1
where 3 >(
select count(distinct salary)
from salaries s2
where s2.salary > s1.salary)
order by salary desc;
#Q4.Display each employee's latest salary using a window function.
select emp_no, salary, from_date
from (select emp_no, salary, from_date,
row_number() over(partition by emp_no
order by from_date desc) as rn
from salaries) as latest_salary
where rn = 1; 
#Q5.Find employees who have worked in more than one department.
select emp_no
from dept_emp
group by emp_no
having count(distinct dept_no) > 1;
#Q6.Create a view named current_employee_details displaying employee number, first name, last name and hire date.
create view current_employee_details as
select emp_no,first_name,last_name,hire_date
from employees;
#Q7.Retrieve employees from the current_employee_details view whose first name starts with 'A'.
select * from current_employee_details
where first_name like "A%";
#Q8.Replace the current_employee_details view so that it displays only employee number, first name and last name.
create or replace view current_employee_details as 
select emp_no,first_name,last_name
from employees;
#Q9.Find duplicate salary records based on emp_no and salary.
select emp_no,salary,count(*) as duplicate_records 
from salaries 
group by emp_no,salary
having count(*) > 1;
#Q10.Calculate average salary for each department and display only departments whose average salary is greater than 60,000.
select d.dept_no,avg(s.salary) as avg_salary
from salaries s
inner join dept_emp de 
on s.emp_no = de.emp_no
inner join departments d 
on de.dept_no = d.dept_no
group by d.dept_no
having avg(s.salary) > 60000;
