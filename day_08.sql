use employees;
-- Q1.Find the employees who were hired in the same year as employee 10001. 
-- Display their employee number, name and hire date.
select emp_no, first_name,hire_date
from employees 
where year(hire_date) = (
select year(hire_date)
from employees
where emp_no = 10001);

-- Q2.Find the department with the highest number of current employees. 
-- Display its department name and employee count.
select d.dept_name,count(de.emp_no) as employee_count
from dept_emp de
inner join departments d
on de.dept_no = d.dept_no
WHERE de.to_date = '9999-01-01'
group by d.dept_name
order by employee_count desc limit 1;

-- Q3.Display employees whose current salary has increased compared with their previous salary. Use LAG().
select emp_no,salary,prevoius_salary
from(select emp_no,salary,
lag(salary) over(partition by emp_no
				order by from_date
) as prevoius_salary,to_date 
from salaries ) as salary_Date
where to_date = '9999-01-01'
and salary > prevoius_salary;

-- Q4.Find the second-highest distinct current salary in the company without using LIMIT.
select max(salary) as second_highest_salary
from salaries 
where to_date = '9999-01-01'
and salary < (
select max(salary) 
from salaries 
where to_date = '9999-01-01');
 
-- Q5. Display the percentage of male and female employees in the company.
select gender,count(*) as total_employees,
round(count(*) * 100.0 /(select count(*) from employees), 
2) as percentage
from employees group by gender;

-- Q6.Create a stored procedure with an IN parameter for department number 
-- and an OUT parameter that returns the current employee count in that department.
delimiter //
create procedure department_nu(
  in d_dept_no char(4),
  out total_count int)
begin
     select 
     count(*) into total_count
     from dept_emp  
     where dept_no = d_dept_no
     and to_date = '9999-01-01';
end //
delimiter ;

CALL department_nu('d001', @total);
SELECT @total;

-- Q7.Create a function that accepts an employee's hire date and returns their years of service.
delimiter //
create function year_of_service(
  hire_date date)
returns int
not deterministic
no sql
begin
return timestampdiff(year,hire_date,curdate());
end // 
delimiter ;
select year_of_service('2020-05-15') as years_of_service;

-- Q8.Create a view showing each department's current average salary.
create view dept_avg as
select d.dept_no,d.dept_name,
avg(s.salary) as average_salary
from salaries s 
inner join dept_emp de
on s.emp_no = de.emp_no
inner join departments d
on de.dept_no = d.dept_no
where s.to_date = '9999-01-01'
and de.to_date = '9999-01-01'
group by d.dept_no,d.dept_name;
select * from dept_avg;

-- Q9.Create an AFTER DELETE trigger on trigger_students that stores the deleted student's 
-- details in student_delete_audit.
delimiter //
create trigger after_student_delete
after delete
on trigger_students
for each row
begin
    insert into student_delete_audit (
        student_id,
        student_name,
        age,
        city
    )
    values (
        old.student_id,
        old.student_name,
        old.age,
        old.city
    );
end //
delimiter ;

-- Q10.Create a one-time SQL Event that inserts 'Year-end review completed' into event_log on 31 December 2026 at 11:00 PM.
create event event_one
on schedule at '2026-12-31 11:00:00'
do 
insert into event_log(message)
values('Year-end review completed');


