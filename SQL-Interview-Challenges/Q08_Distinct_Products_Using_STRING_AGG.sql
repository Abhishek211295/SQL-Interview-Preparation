/*
📌 Question: Find the unique products sold on each date along with the count of distinct products.

CREATE TABLE linkedin_day2 (
    sell_date DATE,
    product VARCHAR(50)
);


INSERT INTO linkedin_day2 VALUES
('2020-05-30', 'Headphone'),
('2020-06-01', 'Pencil'),
('2020-06-02', 'Mask'),
('2020-05-30', 'Basketball'),
('2020-06-01', 'Book'),
('2020-06-02', 'Mask'),
('2020-05-30', 'T-Shirt');
*/

with CTE as 
(
select distinct sell_date, product
from linkedin_day2
)
select sell_date, 
count(distinct product) as Product_count, 
STRING_AGG(product, ',') within group (order by product desc) as Product_list
from CTE
group by sell_date

