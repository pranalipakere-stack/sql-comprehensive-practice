use employees;
create table employee_audit(
audit_id int auto_increment primary key,
emp_no int, first_name varchar(50),
action_type varchar(20),
action_date datetime);

#trigger 
delimiter //
create trigger after_employee_insert
after insert
on employees
for each row
begin
insert into employee_audit(
emp_no,first_name,
action_type,action_date
)
values(
new.emp_no,
new.first_name,
'INSERT',
now()
);
end //
delimiter ;
create database studnet;
use studnet;
create table trigger_students(
student_id int primary key,
student_name varchar(50),
age int,
city varchar(50));
insert into trigger_students
values
(1, 'Rahul', 17, 'Pune'),
(2, 'Priya', 21, 'Mumbai'),
(3, 'Amit', 16, 'Nashik'),
(4, 'Sneha', 24, 'Pune');

delimiter //
create trigger before_student_insert
before insert 
on trigger_students 
for each row
begin 
   if new.age < 18 then
       set new.age = 18;
	end if ;
end //
delimiter ;

insert into trigger_students
values (5, 'Karan', 16, 'Pune');
insert into trigger_students
values (6, 'Aarjun', 22, 'Pune');

select * from trigger_students;


delimiter //
create trigger before_student_update
before update
on trigger_students
for each row
begin
    if new.age < 18 then
        set new.age = 18;
    end if;
end //
delimiter ;

update trigger_students
set age = 15
where student_id = 2;
select * from trigger_students;


delimiter //
create trigger before_student_city_update
before update
on trigger_students
for each row
begin
if new.city = 'unknown' then
set new.city = 'Pune';
end if ;
end //
delimiter ;

update trigger_students
set city = 'Unknown'
where student_id = 2;

select * from trigger_students;

create table student_city_audit (
    audit_id int auto_increment primary key,
    student_id int,
    old_city varchar(50),
    new_city varchar(50),
    updated_at datetime
);

delimiter //
create trigger after_student_city_update
after update
on trigger_students
for each row	
begin 
  if old.city <> new.city then
      insert into student_city_audit(
      student_id,old_city,
      new_city,updated_at
      )
      values(
         old.student_id,
         old.city,new.city,
         now()
         );
   end if;
end //
delimiter ;

update trigger_students
set city = 'Mumbai'
where student_id = 1;

select * from student_city_audit;


delimiter //
create trigger before_student_delete
before delete
on trigger_students
for each row
begin
    if old.city = 'Pune' then
        signal sqlstate '45000'
        set message_text = 'Cannot delete Pune students';
    end if;
end //

delimiter ;
         
         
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
create table student_delete_audit (
    audit_id int auto_increment primary key,
    student_id int,
    student_name varchar(50),
    age int,
    city varchar(50)
);


-- Schedular

-- Check scheduler status:
show variables like 'event_scheduler';

-- Creating a one-time event 
create event one_time_event
on schedule at '2027-01-01 10:00:00'
do 
   insert into event_log(message)
   values('Happy New Year');
   
-- Creating a Recurring Event
create event weekly_event
on schedule every 1 week
starts '2027-01-03 09:00:00'
do 
   insert into event_log(message)
   values('Weekly event executed');
   
   
create event right_now
on schedule every 5 minute
starts '2026-12-25 11:48:00'
do
  insert into event_log(message)
  values('Hello Lerner');


create event monthly_event
on schedule every 1 month
starts '2027-01-01 09:00:00'
ends '2027-12-31 23:59:59'
do
    insert into event_log(message)
    values ('Monthly report generated');
    
show create event right_now;

show events;

-- Altering SQL Events 
alter event daily_report
on schedule every 1 week;

-- We can also change its status:
alter event daily_report disable;
alter event right_now disable;
-- DISABLE → Stops the event from executing without deleting it.
alter event daily_report enable;
-- ENABLE → Activates the event.

-- Check event status using a query
select
    event_name,
    status,
    starts,
    ends,
    interval_value,
    interval_field
from information_schema.events
where event_schema = 'employees';

-- DROP EVENT.
drop event daily_report;

drop event if exists monthly_report;








-- Create a recurring event named daily_employee_report
create event daily_employee_report
on schedule every 1 day
starts '2027-01-01 09:00:00'
ends '2027-01-10 09:00:00'
do
   insert into event_log(message)
   values('Daily employee report generated');
   
   
-- Create a recurring event named weekly_sales_report
create event weekly_sales_report
on schedule every 1 week
starts '2027-01-03 10:00:00'
ends '2027-02-28 10:00:00'
do
   insert into  event_log(message)
   values('Weekly sales report generated');
   
create event year_end_report
on schedule at '2027-12-31 11:00:00'
do
  insert into event_log(message)
  values('Year end report generated');
  
-- You have an event named weekly_sales_report.
alter event weekly_sales_report
on schedule every 1 month
enable;

-- Disable weekly_sales_report.
alter event weekly_sales_report disable;
-- Check all events in the current database.
show events;
-- Enable weekly_sales_report again.
alter event weekly_sales_report enable;

create event monthly_backup
on schedule every 1 month
starts '2027-02-01 12:00:00'
ends '2027-08-01 12:00:00'
do
  insert into event_log(message)
  values('Monthly backup completed');
  
alter event monthly_backup disable;
alter event monthly_backup enable;

create table event_log (
    log_id int auto_increment primary key,
    message varchar(255),
    created_at datetime default current_timestamp
);

show tables like 'event_log';

select * from event_log;

create event practice_right_now
on schedule at'2026-12-25 17:18:00'
do
   insert into event_log(message)
   values('Hello,Ms.Pranali');
   
select * from event_log;