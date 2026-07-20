USE retail_sales_analytics;
show tables
-- sales analysis--
select count(*) as total_count 
from retail_sales

select round(sum(sales_amount),2) as Total_revenue 
from retail_sales

select round(avg(sales_amount),2) as average_sales
from retail_sales

select min(sales_amount) as minimum_sales 
from retail_sales 

select max(sales_amount) as maximum_sales 
from retail_sales 

select sum(quantity) as total_quantity
from retail_sales

select count(distinct product_id) as total_products
from retail_sales

select distinct category
from retail_sales;

select category,round(sum(sales_amount),2) as Total_revenue 
from retail_sales
group by category 
order by Total_revenue desc 

select brand,round(sum(sales_amount),2) as Total_revenue 
from retail_sales 
group by brand 
order by Total_revenue desc


select category,sum(quantity) as total_quantity 
from retail_sales
group by category 
order by total_quantity 

select sales_channel,round(sum(sales_amount),2) as total_revenue
from retail_sales 
group by sales_channel 
order by total_revenue desc

select sales_channel,count(*) as total_transaction
from retail_sales
group by sales_channel 
order by total_transaction desc

SELECT
    month_name,
    ROUND(SUM(sales_amount),2) AS revenue
FROM retail_sales
GROUP BY month, month_name
ORDER BY month;

SELECT
    quarter,
    ROUND(SUM(sales_amount),2) AS revenue
FROM retail_sales
GROUP BY quarter
ORDER BY quarter;


SELECT
    day_name,
    ROUND(SUM(sales_amount),2) AS revenue
FROM retail_sales
GROUP BY day_name
ORDER BY FIELD(day_name,
'Monday',
'Tuesday',
'Wednesday',
'Thursday',
'Friday',
'Saturday',
'Sunday');

select is_weekend,
	   round(sum(sales_amount),2) as revenue
from retail_sales 
group by is_weekend

SELECT
    category,
    ROUND(AVG(discount_pct),2) AS avg_discount
FROM retail_sales
GROUP BY category
ORDER BY avg_discount DESC;

select product_name,max(discount_pct)as highest
from retail_sales 
group by product_name
order by highest
limit 10

select payment_method,round(sum(sales_amount),2) as revenue 
from retail_sales 
group by payment_method 
order by revenue desc 

select payment_method,count(*) as transactions
from retail_sales 
group by payment_method 
order by transactions desc 

select sales_channel,round(sum(sales_amount),2) as average_sales
from retail_sales 
group by sales_channel 
order by average_sales desc

select transaction_id,customer_id,product_name,sales_amount
from retail_sales
order by sales_amount desc
limit 10

--Cutomer analysis-- 
select customer_segment,round(sum(sales_amount),2) as revenue 
from retail_sales
group by customer_segment 
order by revenue desc 

select customer_segment,count(distinct customer_id) as total_cust
from retail_sales 
group by customer_segment
order by total_cust desc

select customer_gender,round(sum(sales_amount),2) as total_revenue 
from retail_sales 
group by customer_gender 
order by total_revenue desc 

select customer_gender,count(*) as total
from retail_sales 
group by customer_gender
order by total desc

select customer_age_group,round(sum(sales_amount),2) as revenue 
from retail_sales
group by customer_age_group 
order by revenue desc

select customer_segment,round(avg(sales_amount),2) as avg_spending
from retail_sales 
group by customer_segment
order by avg_spending desc

select customer_id,round(sum(sales_amount),2) as total 
from retail_sales 
group by customer_id 
order by total desc
limit 10

select customer_id,count(*) as total 
from retail_sales 
group by customer_id 
order by total desc 
limit 10

select customer_segment,sum(quantity) as total 
from retail_sales
group by customer_segment
order by total desc

select customer_segment,customer_gender,
		round(sum(sales_amount),2) as total 
from retail_sales 
group by customer_segment,customer_gender  
order by customer_segment,total desc

select customer_age_group,round((avg(quantity)),2) as avg_quantity 
from retail_sales 
group by customer_age_group 
order by avg_quantity desc

SELECT
    customer_segment,
    ROUND(SUM(sales_amount),2) AS revenue,
    ROUND(
        (SUM(sales_amount) /
        (SELECT SUM(sales_amount) FROM retail_sales)) * 100,
        2
    ) AS contribution_percentage
FROM retail_sales
GROUP BY customer_segment
ORDER BY contribution_percentage DESC;

SELECT
    customer_age_group,
    ROUND(SUM(sales_amount),2) AS revenue,
    ROUND(
        (SUM(sales_amount) /
        (SELECT SUM(sales_amount) FROM retail_sales)) * 100,
        2
    ) AS contribution_percentage
FROM retail_sales
GROUP BY customer_age_group
ORDER BY contribution_percentage DESC;

select product_name,round(sum(sales_amount),2) as total 
from retail_sales 
group by product_name 
order by total desc

select product_name,round(sum(sales_amount),2) as total 
from retail_sales 
group by product_name 
order by total 



SELECT
    product_name,
    SUM(quantity) AS total_quantity
FROM retail_sales
GROUP BY product_name
ORDER BY total_quantity DESC
LIMIT 10;

select category,round(sum(sales_amount),2) as revenue 
from retail_sales 
group by category 
order by revenue desc

select category,round(sum(quantity),2) as revenue 
from retail_sales 
group by category 
order by revenue desc

select brand,round(sum(sales_amount),2) as revenue 
from retail_sales 
group by brand 
order by revenue desc


select brand,sum(quantity) as total 
from retail_sales 
group by brand 
order by total desc

select product_name,round(avg(unit_price),2) as avg_price 
from retail_sales 
group by product_name
order by avg_price desc

select product_name,round(avg(discount_pct),2) as avg_price 
from retail_sales 
group by product_name
order by avg_price desc

select brand,round(avg(discount_pct),2) as avg_price 
from retail_sales 
group by brand
order by avg_price desc

SELECT
    category,
    COUNT(DISTINCT product_id) AS total_products
FROM retail_sales
GROUP BY category
ORDER BY total_products DESC;

SELECT
    brand,
    COUNT(DISTINCT product_id) AS total_products
FROM retail_sales
GROUP BY brand
ORDER BY total_products DESC;
SELECT
    product_name,
    round(avg(sales_amount),2) AS total
FROM retail_sales
GROUP BY product_name
ORDER BY total DESC;

select product_name,round(sum(sales_amount),2) as revenue,
	   round(sum(sales_amount)/
       (select sum(sales_amount) from retail_sales)*100,
       2) as contribution 
from retail_sales
group by product_name 
order by contribution desc
limit 10

select category,round(sum(sales_amount),2) as revenue,
	   round(sum(sales_amount)/
       (select sum(sales_amount) from retail_sales)*100,
       2) as contribution 
from retail_sales
group by category 
order by contribution desc
limit 10

select brand,round(sum(sales_amount),2) as revenue,
	   round(sum(sales_amount)/
       (select sum(sales_amount) from retail_sales)*100,
       2) as contribution 
from retail_sales
group by brand 
order by contribution desc
limit 10

select region,round(sum(sales_amount),2) as total_revenue 
from retail_sales 
group by region 
order by total_revenue desc

select region,round(avg(sales_amount),2) as total_revenue 
from retail_sales 
group by region 
order by total_revenue desc

select region,count(quantity) as total 
from retail_sales 
group by region 
order by total desc

SELECT
    region,
    ROUND(SUM(sales_amount),2) AS revenue,
    ROUND(
        SUM(sales_amount) /
        (SELECT SUM(sales_amount) FROM retail_sales) * 100,
        2
    ) AS contribution_percentage
FROM retail_sales
GROUP BY region
ORDER BY contribution_percentage DESC;

select region,round(sum(sales_amount),2) as revenue, 
	   customer_segment 
from retail_sales 
group by region,customer_segment
order by region,revenue desc

select region,round(sum(sales_amount),2) as revenue, 
	   category 
from retail_sales 
group by region,category
order by region,revenue desc

select region,round(sum(sales_amount),2) as revenue, 
	   brand 
from retail_sales 
group by region,brand
order by region,revenue desc

select region,round(sum(sales_amount),2) as revenue, 
	   payment_method 
from retail_sales 
group by region,payment_method
order by region,revenue desc

select region,count( distinct customer_id ) as total 
from retail_sales 
group by region 
order by total desc

select region,round(avg(discount_pct),2)as total 
from retail_sales 
group by region 
order by total desc

select region,round(sum(sales_amount),2)as total,product_name  
from retail_sales 
group by region,product_name 
order by total desc


select region,round(sum(sales_amount),2)as total,category  
from retail_sales 
group by region,category 
order by total desc

--advance-- 
select product_name,round(sum(sales_amount),2) as revenue,
rank() over(order by sum(sales_amount)desc) as product_rank
from retail_sales
group by product_name
limit 10 

select product_name,round(sum(sales_amount),2) as revenue,
dense_rank()over(order by sum(sales_amount)desc) as dense
from retail_sales 
group by product_name

SELECT
    product_name,
    ROUND(SUM(sales_amount),2) AS revenue,
    ROW_NUMBER() OVER(
        ORDER BY SUM(sales_amount) DESC
    ) AS row_num
FROM retail_sales
GROUP BY product_name;

With product_revenue as (
select category,
product_name,
round(sum(sales_amount),2) as revenue,
row_number() over(
PARTITION BY category
order by sum(sales) desc 
) rn 
from retail_sales 
group by category 
)
select * 
from product_revenue 
where rn=1;




describe retail_sales