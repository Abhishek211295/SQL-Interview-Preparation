/*
Question:
Top 2 product in category by sales

Table:
    Orders

Concepts Used:
Group By, SUM, Row_Number()
*/
--Select * from Orders 

select* from(
Select category, product_id, sum(sales) as total_sales, 
ROW_NUMBER() over(partition by category order by sum(sales) desc) as rn
--Rank() over(partition by category order by sum(sales) desc) as rnk, 
--Dense_Rank() over(partition by category order by sum(sales) desc) as drnk
From Orders 
Group By category, product_id) a
where rn<=2