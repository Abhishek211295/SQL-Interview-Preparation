/*
Question: Find the candidates who possess all three skills – Python, SQL and Java.

Practice Dataset:
CREATE TABLE linkedin_day8 (
id INT,
skills VARCHAR(50)
);
INSERT INTO linkedin_day8 VALUES
(1, 'Python'),
(1, 'SQL'),
(1, 'Java'),
(2, 'Python'),
(2, 'Python'),
(2, 'SQL'),
(3, 'Python'),
(3, 'Java');
*/

select id
from linkedin_day8
where skills in ('SQL', 'Python', 'Java')
group by id
having count(distinct Skills) = 33
