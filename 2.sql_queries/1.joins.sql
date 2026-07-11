  -- JOINS -- 
use company_db;
show tables;
select * from company_data;
select * from emp_background;

-- 1. Build a complete employee profile by joining employee and background tables.
SELECT * FROM company_data
INNER JOIN emp_background
ON company_data.employee_id = emp_background.employee_id;

-- 2. Find employees whose current salary is higher than their previous salary.
select 
company_data.employee_id,
company_data.first_name,
company_data.salary,
emp_background.previous_company,
emp_background.previous_salary
from company_data
inner join emp_background
on company_data.employee_id = emp_background.employee_id
where company_data.salary > emp_background.previous_salary;

-- 3. Find employees whose current salary is lower than their previous salary.
select 
company_data.employee_id,
company_data.first_name,
company_data.salary,
emp_background.previous_company,
emp_background.previous_salary
from company_data
inner join emp_background
on company_data.employee_id = emp_background.employee_id
where company_data.salary < emp_background.previous_salary;

-- 4. Calculate salary hike for each employee.
select 
company_data.employee_id,
company_data.first_name,
company_data.salary as current_salary,
(company_data.salary-emp_background.previous_salary) as hike 
from company_data 
inner join emp_background 
on company_data.employee_id = emp_background.employee_id;

-- 5. Find average salary hike by previous company.
select
emp_background.previous_company,
round(avg( company_data.salary - emp_background.previous_salary), 2) as avg_salary_hike
from company_data 
inner join emp_background 
on company_data.employee_id = emp_background.employee_id
group by emp_background.previous_company
order by avg_salary_hike desc;

-- 6. Count employees by previous company.
select
emp_background.previous_company,
count(*) as total_employees
from company_data
inner join emp_background
on company_data.employee_id = emp_background.employee_id
group by emp_background.previous_company
order by total_employees desc;

-- 7. Find employees from each location with their department.
select
company_data.employee_id,
company_data.first_name,
company_data.department,
emp_background.location
from company_data
inner join emp_background
on company_data.employee_id = emp_background.employee_id;

-- 8. List Finance employees with previous company details.
select
company_data.employee_id,
company_data.first_name,
company_data.department,
emp_background.previous_company,
emp_background.previous_salary
from company_data
inner join emp_background
on company_data.employee_id = emp_background.employee_id
where company_data.department = 'Finance';

-- 9. Find top 10 salary hikes.
select 
company_data.employee_id,
company_data.first_name,
company_data.salary as current_salary,
(company_data.salary-emp_background.previous_salary) as hike 
from company_data 
inner join emp_background 
on company_data.employee_id = emp_background.employee_id
order by hike desc
limit 10;

-- 10. Find departments with employees from Accenture.
select
company_data.department,
company_data.first_name,
emp_background.previous_company
from company_data
inner join emp_background
on company_data.employee_id = emp_background.employee_id
where emp_background.previous_company = 'Accenture';

-- 11. Find employees hired after working at Cognizant.
select
company_data.employee_id,
company_data.first_name,
emp_background.previous_company
from company_data
inner join emp_background
on company_data.employee_id = emp_background.employee_id
where emp_background.previous_company = 'Cognizant';

-- 12. Compare current and previous salaries. 
select
company_data.employee_id,
company_data.first_name,
company_data.salary as current_salary,
emp_background.previous_salary,
(company_data.salary - emp_background.previous_salary) as salary_difference
from company_data
inner join emp_background
on company_data.employee_id = emp_background.employee_id;

-- 13. Highest-paid employee from each previous company.
select
company_data.employee_id,
company_data.first_name,
company_data.salary,
emp_background.previous_company
from company_data
inner join emp_background
on company_data.employee_id = emp_background.employee_id
where company_data.salary in
(select max(company_data.salary)
from company_data
inner join emp_background
on company_data.employee_id = emp_background.employee_id
group by emp_background.previous_company);

-- 14.Find employees who don't have any background information. //LEFT JOIN//
select * from company_data
left join emp_background
on company_data.employee_id = emp_background.employee_id;

-- 15.Show all employees, even if they don't have background details.
select
company_data.employee_id,
company_data.first_name,
company_data.department,
emp_background.previous_company,
emp_background.location
from company_data
left join emp_background
on company_data.employee_id = emp_background.employee_id;

-- 16.Show all employee background records, even if there is no matching employee.//RIGHT JOIN //
select
company_data.employee_id,
company_data.first_name,
emp_background.previous_company,
emp_background.location
from company_data
right join emp_background
on company_data.employee_id = emp_background.employee_id;

 -- 17.Count employees in each location.
select
emp_background.location,
count(company_data.employee_id) as total_employees
from company_data
left join emp_background
on company_data.employee_id = emp_background.employee_id
group by emp_background.location;

 --  18.Find employees working in the same department.// SELF JOIN // 
select
employee1.first_name,
employee2.first_name,
employee1.department
from company_data as employee1
inner join company_data as employee2
on employee1.department = employee2.department
where employee1.employee_id <> employee2.employee_id;

-- 19.Find employees having the same job title.
select
a.first_name as employee1,
b.first_name as employee2,
a.job_title
from company_data a
join company_data b
on a.job_title = b.job_title
and a.employee_id <> b.employee_id;

-- 20.Show matched and unmatched records from both tables.// FULL-OUTER-JOIN //
select * from company_data
left join emp_background
on company_data.employee_id = emp_background.employee_id
union
select* from company_data
right join emp_background
on company_data.employee_id = emp_background.employee_id;

-- --------------------END----------------------------



