-- WINDOW FUCTIONS -- 
use company_db;
show tables;
select * from company_data;
select * from emp_background;
 
 -- --------------------\\ROW_NUMBER()// ----------------------------------------
-- 1. Assign a unique row number to every employee based on salary (highest to lowest). 
select employee_id,
first_name,
department,salary,
row_number() over(order by salary desc) as row_num
from company_data;
-- 2.Assign a row number to employees within each department based on salary.
select
employee_id,first_name,department,salary,
row_number() over(partition by department order by salary desc) as row_num
from company_data;

-- -------------------\\RANK()// ------------------------------------------------
-- 3.Rank employees by salary from highest to lowest.
select employee_id,first_name,department,salary,
rank() over(order by salary desc) as salary_rank
from company_data;
-- 4.Rank employees within each department based on salary.
select employee_id,first_name,department,salary,
row_number() over(partition by department order by salary desc) as row_num
from company_data;

-- -----------------------\\DENSERANK()// ------------------------------------
-- 5.Assign a dense rank to employees based on salary.
select employee_id,first_name,department,salary,
dense_rank() over(order by salary desc) as salary_rank
from company_data;
-- 6.Find the top 3 highest-paid employees in each department using dense_rank().
with department_rank as
(select employee_id,
first_name,
department,
salary,
dense_rank() over(partition by department
order by salary desc) as salary_rank from company_data)
select *
from department_rank
where salary_rank <= 3;

-- -----------------------------\\LAG()//------------------------------- --
-- 7.Show each employee's salary along with the previous employee's salary.
select
employee_id,
first_name,
salary,
lag(salary) over(order by salary desc) as previous_salary
from company_data;

-- ------------------------\\ LEAD()//------------------------------------ --
-- 8.Show each employee's salary along with the next employee's salary.
select
employee_id,
first_name,
salary,
lead(salary) over(order by salary desc) as next_salary
from company_data;

-- -------------------------------------\\ SUM() OVER() //------------------- --
-- 9.Calculate the running total of salaries ordered by hire date.
select
employee_id,
first_name,hire_date,salary,
sum(salary) over(order by hire_date) as running_total
from company_data;

-- ---------------\\NTILE()//--------------------------------------------------- --
-- 10.Divide employees into 4 salary quartiles.
select
employee_id,
first_name,
department,
salary,
ntile(4) over(order by salary desc) as salary_quartile
from company_data;
  
  -- -- ---------------------END------------------------------------------