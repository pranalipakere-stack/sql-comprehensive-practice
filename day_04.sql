use employees;
#Q1. Update the age of the student whose student_id = 2 to 22.
update practice_students set age = 22
where student_id = 2;
#Q2.Delete the student record whose student_id = 3.
delete from practice_students 
where student_id = 3;
#Q3.Add a new column named city with datatype VARCHAR(50) to the practice_students table.
alter table practice_students add column city varchar(50);
#Q4.Calculate the number of days between 2025-01-01 and 2025-12-31. 
select timestampdiff(day, '2025-01-01', '2025-12-31') as result;
#Q5.Display each employee's emp_no and average salary rounded to 2 decimal places.
select emp_no,round(avg(salary),2) as results
from salaries
group by emp_no;
#Q6.Find employees whose salary is greater than their own average salary using a correlated subquery.
select e1.emp_no,e1.salary
from salaries e1
where e1.salary >(
select avg(e2.salary)
from salaries e2
where e2.emp_no = e1.emp_no)
order by e1.salary desc;
#Q7.Use a recursive CTE to generate numbers from 1 to 10. 
with recursive countdown as(
select 1 as num
union all
select num + 1
from countdown
where num < 10)
select * from countdown;
#Q8.Find employees who belong to departments managed by employee 110022. 
select e.emp_no, d.dept_no, d.dept_name
from employees e
inner join dept_emp de
on e.emp_no = de.emp_no
inner join departments d
on de.dept_no = d.dept_no
where de.dept_no in (
select dept_no
from dept_manager
where emp_no = 110022);
#Q9.Write the logical execution order of these SQL clauses: 
#FROM, WHERE, GROUP BY, HAVING, SELECT, DISTINCT, ORDER BY, LIMIT
-- From - select the table 
-- where - filters individual rows
-- Group by - groups matching records
-- having - filters group
-- select - select columns and calculate results
-- distinct - removes duplicate
-- order by - sort results
-- limit - restricts the number of rows
#Q10.Display the top 5 employees with the highest average salary
with employee_avg as (
select emp_no,
round(avg(salary), 2) as avg_salary
from salaries
group by emp_no),
employee_rank as (
select emp_no,avg_salary,
rank() over(order by avg_salary desc) as salary_rank
from employee_avg)
select emp_no, avg_salary, salary_rank
from employee_rank
where salary_rank <= 5
order by salary_rank;
