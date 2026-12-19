use employees;

select emp_no,avg(salary) as avg_salary
from salaries
group by emp_no;

#using window function 
select emp_no,salary,
avg(salary) over() as avg_salary
from salaries;

select emp_no,salary,
avg(salary) over(partition by emp_no) as employee_avg_salary
from salaries;

select emp_no,salary,
row_number() over(order by salary desc) as row_num
from salaries;

select s.emp_no,s.salary,
d.dept_no,
row_number() over(partition by d.dept_no
order by s.salary desc) as row_num
from salaries s
inner join dept_emp d
on s.emp_no = d.emp_no;

select s.emp_no,s.salary,
d.dept_no,
rank() over(partition by d.dept_no
order by s.salary desc) as salary_rank
from salaries s
inner join dept_emp d
on s.emp_no = d.emp_no;

select s.emp_no,s.salary,
d.dept_no,
dense_rank() over(partition by d.dept_no
order by s.salary desc) as salary_rank
from salaries s
inner join dept_emp d
on s.emp_no = d.emp_no;

select emp_no,
salary ,
from_date,
lag(salary) over(partition by emp_no
order by from_date) as previous_salary
from salaries;

select emp_no,salary,
from_date,
lead(salary) over(partition by emp_no
order by from_date) as next_date
from salaries;

select emp_no,salary,
from_date,
sum(salary) over(partition by emp_no
order by from_date) as running_salary_total
from salaries;-
