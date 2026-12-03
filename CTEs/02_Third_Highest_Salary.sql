/*
Question:
    Find the third-highest distinct salary in each department
    without using Window Functions, LIMIT or TOP.

Table:
    Employee

Concepts Used:
    CTE, INNER JOIN, MAX(), GROUP BY
*/

-- Solution:

With CTE as 
(
Select dept_id , max(salary) as highest_Salary
From Employee 
Group by dept_id
), 
CTE2 as(
Select e.dept_id, max(salary) as Second_Highet_Salary
From Employee e 
Inner Join CTE c 
On e.dept_id =c.dept_id
where e.salary < c.highest_Salary
group by e.dept_id
)
Select e.dept_id, max(salary) as Third_Highet_Salary
From Employee e 
Inner Join CTE2 c2 
On e.dept_id =c2.dept_id
where e.salary < c2.Second_Highet_Salary
group by e.dept_id