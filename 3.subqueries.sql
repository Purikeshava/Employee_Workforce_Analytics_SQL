-- SUB-QUERIES --
use company_db;
show tables;
select * from company_data;
select * from emp_background;

-- 1. Employees earning above company average salary.
select * from company_data
where salary > (select avg(salary) from company_data);

-- 2. Highest-paid employee in the company.
select * from company_data
where salary =(select max(salary) from company_data);

-- 3. Second highest salary.
select
employee_id,
first_name,
department,
salary
from company_data
where salary =(select max(salary)
from company_data
where salary <(select max(salary)from company_data));

-- 4. Third highest salary.
select
employee_id,
first_name,
department,
salary
from company_data
where salary =
(select max(salary)
from company_data
where salary <(select max(salary)
from company_data
where salary < (select max(salary)from company_data)));

-- 5. Highest-paid employee in each department. 
select
employee_id,
first_name,
department,
salary
from company_data
where salary in
(select max(salary) from company_data
group by department);

-- 6. Employees earning above department average.
select * 
from company_data c1
where salary >
(select avg(salary)
from company_data c2
where c1.department = c2.department);

-- 7. Departments with above-average salaries.
select
department,
avg(salary) as avg_salary
from company_data
group by department
having avg(salary) > (select avg(salary) from company_data);

-- 8. Employees with previous salary above average.
select
company_data.employee_id,
company_data.first_name,
emp_background.previous_salary
from company_data
inner join emp_background
on company_data.employee_id = emp_background.employee_id
where emp_background.previous_salary >
(select avg(previous_salary) from emp_background);

-- 9. Employees from the department with the most employees.
select
employee_id,
first_name,
department
from company_data
where department =
(select department
from company_data
group by department
order by count(*) desc
limit 1);

-- 10. Employees whose salary is above Finance department average.
select
employee_id,
first_name,
department,
salary
from company_data
where salary >
(select avg(salary)
from company_data
where department = 'Finance');

-- ----------------END--------------------