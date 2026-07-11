-- CTE (COMMON-TABLE-EXPRESSIONS) --
use company_db;
show tables;
select * from company_data;
select * from emp_background;

-- 1. Calculate salary hike using a CTE.
with salary_hike as
(select
company_data.employee_id,
company_data.first_name,
company_data.salary,
emp_background.previous_salary,
(company_data.salary - emp_background.previous_salary) as salary_hike
from company_data
inner join emp_background
on company_data.employee_id = emp_background.employee_id)
-- TO EXECUTE CTE --
select *from salary_hike;

-- 2. Find employees earning above their department's average salary.
with department_average as
(select department,
avg(salary) as avg_salary
from company_data
group by department)
select
company_data.employee_id,
company_data.first_name,
company_data.department,
company_data.salary,
department_average.avg_salary
from company_data
inner join department_average
on company_data.department = department_average.department
where company_data.salary > department_average.avg_salary;
-- TO EXCECUTE CTE --
SELECT * FROM department_average;

-- 3.Find the average salary of each department and display only departments with an average salary greater than 60,000.
with department_average as
(select department,avg(salary) as avg_salary
from company_data
group by department)
select department,avg_salary
from department_average
where avg_salary > 60000;

-- 4.Find employees whose current salary increased by more than 20% compared to their previous salary.
with salary_hike as
(select company_data.employee_id,
company_data.first_name,
company_data.salary,
emp_background.previous_salary,
	((company_data.salary - emp_background.previous_salary) * 100.0 / emp_background.previous_salary) as hike_percentage
from company_data
inner join emp_background
on company_data.employee_id = emp_background.employee_id)select
employee_id,first_name,salary,previous_salary,hike_percentage
from salary_hike
where hike_percentage > 20;

-- 5.Find the top 3 highest-paid employees in the company using a CTE.
with top_salary as
(select employee_id,
first_name,
department,
salary
from company_data
order by salary desc
limit 3)
select * from top_salary;

-- 6.Find the previous company that has the highest average previous salary.
with company_average as
(select previous_company,
avg(previous_salary) as avg_previous_salary
from emp_background
group by previous_company)
select previous_company,
avg_previous_salary
from company_average
order by avg_previous_salary desc
limit 1;

-- 7.Find employees hired after the average hire date of their department.
with department_hire_date as
(select department,
avg(hire_date) as avg_hire_date
from company_data
group by department)
select company_data.employee_id,
company_data.first_name,
company_data.department,
company_data.hire_date,
department_hire_date.avg_hire_date
from company_data
inner join department_hire_date
on company_data.department = department_hire_date.department
where company_data.hire_date > department_hire_date.avg_hire_date;

-- 8.Categorize employees into salary bands using CASE:
with salary_band as
(select employee_id,
first_name,
department,
salary,
case
when salary < 40000 then 'Low'
when salary between 40000 and 70000 then 'Medium'
else 'High'
end as salary_category from company_data)
select * from salary_band;

-- ----------------------END------------------------------
