/*
Question: Find the second-highest salary in each department
without using LIMIT or TOP.

Database: SQL Server (T-SQL)
Concepts: CTE, MAX(), INNER JOIN, WHERE, GROUP BY

Sample data: Employee
emp_id  emp_name  dept_id  salary  manager_id  emp_age  dob
1       Ankit     100      10000   4           39       1987-11-13
2       Mohit     100      15000   5           48       1978-11-13
3       Vikas     100      10000   4           37       1989-11-13
4       Rohit     100      5000    2           16       2010-11-13
5       Mudit     200      12000   6           55       1971-11-13
6       Agam      200      12000   2           14       2012-11-13
7       Sanjay    200      9000    2           13       2013-11-13
8       Ashish    200      5000    2           12       2014-11-13
9       Mukesh    300      6000    6           51       1975-11-13
10      Rakesh    500      7000    6           50       1976-11-13

Approach:
1. Calculate the highest salary in each department using a CTE.
2. Join the Employee table with the CTE on dept_id.
3. Exclude the highest salary using WHERE.
4. Calculate MAX() of the remaining salaries in each department.
*/

;WITH CTE AS
(
    SELECT dept_id, MAX(salary) AS Highest_Salary
    FROM Employee
    GROUP BY dept_id
)
SELECT e.dept_id, MAX(e.salary) AS Second_Highest_Salary
FROM Employee e
INNER JOIN CTE c
    ON e.dept_id = c.dept_id
WHERE e.salary < c.Highest_Salary
GROUP BY e.dept_id;

/*
Expected output (row order may vary):
dept_id  Second_Highest_Salary
100      10000
200      9000

Notes:
- Returns the second-highest distinct salary.
- Departments 300 and 500 are excluded because they have no
  second distinct salary.
- Requires an existing Employee table with the sample data.
*/
