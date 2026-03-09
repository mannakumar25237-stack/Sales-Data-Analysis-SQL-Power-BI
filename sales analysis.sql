create database sales_project;
use sales_project;

select * from sales_data;

----- TOTAL SALES
select sum(sales_amount) as total_ammount
from sales_data;

----- SALES BY REGION
select region,sum(sales_amount) as total_sales
from sales_data
group by region
order by total_sales desc;

----- SALES BY PRODUCT CATEGORY
select product_category, sum(sales_amount) as total_sales
from sales_data
group by product_category
order by total_sales desc;

----- MONTHLY SALES TREND
select monthname(sale_date) as month,
sum(sales_amount) as total_sales
from sales_data
group by month
order by month;

----- TOP SALES REPRESENTATIVES
select sales_rep,
sum(sales_amount) as total_sales
from sales_data
group by sales_rep
order by total_sales desc
limit 5;

----- PROFIT CALCULATION
select product_id,
(unit_price - unit_cost) * quantity_sold as profit
from sales_data;

----- RUNNING TOTAL (WINDOW FUNCTION)
select sale_date,sales_amount,
sum(sales_amount)over(order by sale_date) as running_total
from sales_data;

----- RANK SALES REP (WINDOW FUNCTION)
select sales_rep,sum(sales_amount) as total_sales,
rank() over(order by sum(sales_amount) desc)as sales_rank
from sales_data
group by sales_rep;

----- SALES DIFFERENCE (LAG FUNCTION)
select sale_date,sales_amount,
lag(sales_amount) over(order by sale_date) as previous_sales
from sales_data;

----- NTILE (DIVIDE INTO 4 GROUPS)
select sales_rep,sales_amount,
ntile(4) over(order by sales_amount) as sales_group
from sales_data;























