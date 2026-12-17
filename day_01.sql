use employees;
select * from employees;
#1. Display the first name, last name and hire date of employees who joined after 1 January 2000. Sort by hire date from newest to oldest.
select first_name, last_name, hire_date
from employees
where hire_date > '2000-01-01'
order by hire_date desc;
#2. Find the total number of employees in each gender category.
select gender,count(emp_no) as total_employee
from employees group by gender;
#3. Display employees whose first name starts with the letter 'A' and whose gender is 'F'.
select gender,first_name 
from employees
where first_name like "A%" and 
gender = "F";
#4.Find the second-highest distinct salary from the salaries table.
select max(salary) as second_higest_salary 
from salaries
where salary <(select max(salary) from salaries);
#5.Display the average salary for each employee, but show only employees whose average salary is greater than 60,000.
select emp_no,avg(salary) avg_salary
from salaries 
group by emp_no 
having avg_salary > 60000;
#Q6. Display employee full names in uppercase and their first names in reverse order.
select upper(concat(first_name, ' ', last_name)) as full_name,
reverse(first_name) as rev_name
from employees;
#Q7:Categorize employees' salaries:- Greater than 80,000 → Very High
#- 50,000 to 80,000 → High- Below 50,000 → Low
select 
emp_no,
case
when salary > 80000 then "Very High"
when salary between 50000 and 80000 then "High"
else "Low"
end as salary_status
from salaries;
#Q8.Find the total number of employees in each department. Display:
#- Department name - Employee count
select d.dept_name ,count(e.emp_no)
from departments d 
left join dept_emp e
on d.dept_no=e.dept_no
group by d.dept_name;
#Q9.Display all departments, including departments that have no employees.
select d.dept_name,count(e.emp_no) as total_employees
from dept_emp e
right join departments d
on e.dept_no = d.dept_no
group by d.dept_name;
#Q10.Find employees who earn more than the overall average salary.
select emp_no,salary 
from salaries 
where salary >(select
avg(salary) from salaries);
