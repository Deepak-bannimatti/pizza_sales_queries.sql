--use the databases which has data
use Pizza_db;

-- lets see the table data--
select * from Pizza_data;

--total revenue
select sum(total_price) as Total_revenue from Pizza_Data

--avg order value
select sum(total_price) / COUNT (distinct order_id) as avg_order_values from pizza_data 

--total pizza sold
select sum (quantity) as Total_pizza_sold from Pizza_Data

--total orders
select count (distinct order_id) As Total_orders from Pizza_Data




----rename table Pizza_Data to Pizza_sales_Data  (this is used in mysql to change table name)
----select * from Pizza_sales_Data;
----select *from Pizza_Data


----to change table name in ssms we use
--EXEC sp_rename 'Pizza_Data', 'Pizza_sales_Data';

----to check the tables in data base
--SELECT TABLE_NAME 
--FROM INFORMATION_SCHEMA.TABLES;

----to see the table
--select * from Pizza_sales_Data;

----to change table name as it was before in ssms we use
--EXEC sp_rename 'Pizza_sales_Data','Pizza_Data';

--select table_name
--from information_schema.tables;

----to see the table
--select * from Pizza_Data;

--lets continue

---we get more decimals
select
cast (sum(quantity) as decimal (10,2)) / 
cast(count (distinct order_id) as decimal (10,2))as Avg_pizza_per_order 
from pizza_data

--- to get only 2 decimals
select 
cast(cast (sum(quantity) as decimal (10,2)) / 
cast(count (distinct order_id) as decimal (10,2)) as decimal(10,2)) as Avg_pizza_per_order
from pizza_data

---other quary to get 2 decimals
SELECT 
CAST(SUM(quantity) * 1.0 / COUNT(DISTINCT order_id) AS DECIMAL(10,2)) AS Avg_pizza_per_order
FROM pizza_data;


--to check the week_day order -- (daily trend)
select
datename (DW, order_date)as order_day,
count(distinct order_id) as Total_orders
from pizza_data
group by DATENAME(dw,order_date)


--hourly trend on each day
select DATEPART(hour,order_time) as order_hrs, count(distinct order_id) as total_orders
from pizza_data
group by DATEPART (hour, order_time)
order by DATEPART(hour,order_time)

--percentage sales by pizza category
select pizza_category,sum (total_price) as total_sales ,
sum(Total_price) * 100 /(select sum (total_price) from pizza_DATA) as PCT
from pizza_data
group by pizza_category

-- lets make only 2 decimals
select pizza_category,
cast(sum(Total_price) * 100 /(select sum (total_price) from pizza_DATA)as decimal (10,2))  as PCT
from pizza_data
group by pizza_category

--lets do 3 colums as follows
select pizza_category,
sum (total_price) as total_sales, 
sum(Total_price) * 100 /(select sum (total_price) from pizza_DATA) as PCT
from pizza_data
group by pizza_category


--if only january month 
select pizza_category,
sum (total_price) as total_sales ,
sum(Total_price) * 100 /(select sum (total_price) from pizza_DATA 
where month(order_date)=1) as PCT
from pizza_data
where month(order_date)=1
group by pizza_category

--pizza size and total sales , 2 decimals in pct
select Pizza_size , 
cast (sum(total_price) as decimal(10,2)) as total_sales ,
cast(sum(Total_price) * 100 /(select sum (total_price) from pizza_DATA) as decimal (10,2)) as PCT
from pizza_data
where datepart (quarter,order_date) =1
group by Pizza_size 
order by pct desc

--total pizza sold by category
select pizza_category, sum (quantity) as Total_pizzas_sold from Pizza_Data
group by pizza_category

--top 5 best pizza sold 
select top 5 pizza_name , sum (quantity) as total_pizzas_sold
from pizza_data
group by pizza_name
order by sum (quantity)desc

--top 5 best sellers  by month wise (augest)
select top 5 pizza_name , sum (quantity) as total_pizzas_sold
from pizza_data
where month (order_date) = 8
group by pizza_name
order by sum (quantity)desc