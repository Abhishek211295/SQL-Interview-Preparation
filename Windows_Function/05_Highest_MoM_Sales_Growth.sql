--4- Among all the sub categories..which sub category had highest month over month growth by sales in Jan 2020.

with cte as (select sub_category, FORMAT(order_date, 'yyyy-MM') as year_month, sum(sales) as total_sales
from orders
where order_date between '2019-12-01' and '2020-02-01'
group by sub_category, format(order_date, 'yyyy-MM')
), 
cte2 as (
select *, 
	lag(total_sales) over(partition by sub_category order by year_month) as prev_sales
	from cte
	)
	select  top 1 *, total_sales-prev_sales / prev_sales as MOM_growth 
	from cte2
	where year_month = '2020-01'
	order by MOM_growth desc