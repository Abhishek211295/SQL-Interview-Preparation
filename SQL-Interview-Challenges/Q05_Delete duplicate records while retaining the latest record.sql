--Question: Delete duplicate records from a table while retaining only the latest record for each employee.

CREATE TABLE Employee_Duplicates (
    id INT PRIMARY KEY,
    emp_id INT,
    emp_name VARCHAR(50),
    salary INT,
    updated_date DATE
);

INSERT INTO Employee_Duplicates VALUES
(1, 101, 'Amit', 40000, '2026-01-01'),
(2, 101, 'Amit', 45000, '2026-02-01'),
(3, 102, 'Rahul', 50000, '2026-01-01'),
(4, 102, 'Rahul', 55000, '2026-03-01'),
(5, 103, 'Priya', 60000, '2026-01-01'),
(6, 101, 'Amit', 48000, '2026-04-01');



with cte1 as 
(
Select *, 
Row_Number() over(Partition by emp_id order by Updated_date desc) as rn 
from Employee_Duplicates
)
Delete from cte1
where rn >1