select count(*) from pizza_sales;

describe pizza_sales;

/* Data Cleaning*/
update pizza_sales
set order_date = str_to_date(order_date, '%d-%m-%Y');

set sql_safe_updates = 0;

alter table pizza_sales
modify column order_date date;

update pizza_sales
set order_time = str_to_date(order_time, '%H:%i:%s');

alter table pizza_sales
modify column order_time time;

/* Total Revenue*/
select round(sum(total_price))as total_revenue from pizza_sales;

/* Average Order Value*/
select round(sum(total_price) / count(distinct order_id)) as avg_order_value from pizza_sales;

/* Total Pizza's Sold*/
select sum(quantity) as total_quantity from pizza_sales;

/* Total Orders Sold*/
select count(distinct order_id) as orders_sold from pizza_sales;

/* Average Pizza per Order*/
select cast(cast(sum(quantity) as decimal (10,2)) / 
cast(count( distinct order_id) as decimal (10,2)) as decimal (10,2)) as avg_pizzaperorder 
from pizza_sales;

/* Daily Order value*/
select dayname(order_date) as day_name, count(distinct order_id) as total_count
from pizza_sales group by dayname(order_date);

/* Monthly Orders*/
select monthname(order_date) as month, count(distinct order_id) as total_count
from pizza_sales group by monthname(order_date);

/* Pizza Category Sales Pecentage*/
select pizza_category, sum(total_price) as total_sales,
sum(total_price) * 100 / (select sum(total_price) from pizza_sales) as PCT from pizza_sales group by pizza_category;

/* Pizza Size Sales Percentage*/
select pizza_size, sum(total_price) as total_sales,
sum(total_price) * 100 / (select sum(total_price) from pizza_sales) as PCT from pizza_sales group by pizza_size;

/* Top 5 Selling Pizza's by Sales*/
select pizza_name, sum(total_price) as total_revenue from pizza_sales
group by pizza_name order by sum(total_price) desc limit 5;

/* Bottom 5 Selling Pizza's by Sales*/
select pizza_name, sum(total_price) as total_revenue from pizza_sales
group by pizza_name order by sum(total_price) limit 5;

/* Top 5 Selling Pizza's by Quantity*/
select pizza_name, count(distinct order_id) as total_quantity from pizza_sales
group by pizza_name order by count(distinct order_id) desc limit 5;

/* Bottom 5 Pizza's by Qunatity*/
select pizza_name, count(distinct order_id) as total_quantity from pizza_sales
group by pizza_name order by count(distinct order_id) limit 5;