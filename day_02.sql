use employees;
#Q1.Find employees who have never received a salary record.
select e.emp_no,e.first_name,
e.last_name,s.salary 
from employees e
left join salaries s
on e.emp_no = s.emp_no
where s.emp_no is null;
#Q2.Display each department name and the total salary amount associated with that department.
select d.dept_name,sum(s.salary) as total_salary 
from salaries s 
inner join dept_emp de
on s.emp_no = de.emp_no
inner join departments d 
on de.dept_no = d.dept_no
group by d.dept_name;
#Q3.Find employees whose salary is greater than the salary of employee 10001.
select emp_no,salary
from salaries 
where salary > all(
select salary from salaries
where emp_no =10001);
#Q4.Using a CTE, find the highest salary in each department.
with max_salary as(
select d.dept_no,d.dept_name,max(s.salary)
from salaries s
inner join dept_emp de
on s.emp_no = de.emp_no
inner join departments d
on de.dept_no = d.dept_no
group by d.dept_no)
select * from max_salary;
#Q5.Find departments whose average salary is greater than the overall company average salary.
with dept_avg as (
select d.dept_no,
d.dept_name,avg(s.salary) as avg_salary
from departments d
inner join dept_emp de
on d.dept_no = de.dept_no
inner join salaries s
on de.emp_no = s.emp_no
where de.to_date = '9999-01-01'
and s.to_date = '9999-01-01'
group by d.dept_no, d.dept_name)
select dept_name, avg_salary
from dept_avg
where avg_salary > (
select avg(salary)
from salaries
where to_date = '9999-01-01');
#Q6.Find employees who work in the same department as employee 10001, excluding employee 10001.
select emp_no, dept_no
from dept_emp
where dept_no = (
select dept_no
from dept_emp
where emp_no = 10001)
and emp_no <> 10001;
#Q7.Find employee numbers that appear in both the employees and dept_manager tables. 
select e.emp_no
from employees e
join dept_manager dm 
on e.emp_no = dm.emp_no;
#Q8.Display all employee numbers from employees and dept_manager, including duplicates.
select emp_no from employees
union all
select emp_no from dept_manager;   
#Q9.Create a table named practice_students with these requirements:
create table practice_students 
(student_id int primary key,student_name varchar(100) not null,
age int(3),email varchar(100) unique);
#Q10.Insert three records into the practice_students table. 
insert into practice_students(
student_id,student_name,age,email)
values(1,"Pranali Pakere",20,"pranali@gmail.com"),
(2,"Jyoti Pawar",21,"jyoti@gmail.com"),
(3,"Aarti Kutkute",20,"aarti@gmail.com");
select * from practice_students;