/*
📌 Question: Find duplicate records in a table based on the name and email columns.
CREATE TABLE bronze_linkedin_day3 (
    id INT,
    name VARCHAR(50),
    email VARCHAR(100)
);
INSERT INTO bronze_linkedin_day3 VALUES
(1, 'Arun', 'arun@gmail.com'),
(2, 'Arun', 'arun@gmail.com'),
(3, 'Arun', 'arun@gmail.com'),
(4, 'Rahul', 'rahul@gmail.com'),
(5, 'Rahul', 'rahul@gmail.com'),
(6, 'Priya', 'priya@gmail.com');

select * from bronze_linkedin_day3
*/


select email, name
from bronze_linkedin_day3
group by email, name
having count(*)>1