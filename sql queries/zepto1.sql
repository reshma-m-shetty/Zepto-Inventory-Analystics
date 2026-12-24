create schema zepto;
use zepto;

alter table zepto rename column `ï»¿category` to category;

select count(*) from zepto;

select * from zepto;

SELECT * FROM zepto
WHERE name IS NULL
OR
category IS NULL
OR
mrp IS NULL
OR
discount_percent IS NULL
OR
discounted_selling_price IS NULL
OR
weight_in_gms IS NULL
OR
available_quantity IS NULL
OR
out_of_stock IS NULL
OR
quantity IS NULL;

select category,discounted_selling_price from zepto;

select name from zepto where out_of_stock="TRUE";

select count(name) from zepto where out_of_stock="TRUE";

select name,mrp,weight_in_gms from zepto order by mrp desc limit 20;

select name,discount_percent from zepto where discount_percent>=30;

select category,count(name) as count from zepto group by category;

select name,avg(mrp) as avg from zepto group by name;

-- revenue
select category,sum(mrp) as revenue from zepto group by category;

-- avg by category
select category,avg(mrp) as avg_mrp from zepto group by category;

-- 7
select category,min(mrp)as min_mrp,max(mrp) as max_mrp  from zepto group by category;

-- 8
select name,weight_in_gms from zepto where weight_in_gms >1000;

-- 9


-- 10
select name,discount_percent from zepto order by discount_percent desc limit 20;

-- 11
select name,avg(mrp-discounted_selling_price) as discounted_amount from zepto group by name ;

-- 12
select name,discount_percent from zepto where discount_percent>=20;

-- 13
select name,mrp,CASE when discounted_selling_price < 200 then 'budget' when discounted_selling_price <= 500 then 'mid range'
else 'premium' end as category from zepto;

-- 14
select name,discounted_selling_price,discount_percent from zepto where discount_percent>=50;

-- 15
select category,count(name) from zepto group by category;

-- 16
select category,sum(mrp),dense_rank() over(order by sum(mrp) desc) as rank_position from zepto  group by category limit 10  ;

-- 17
with c as (select * ,rank() over(partition by category order by discount_percent desc ) as r from zepto)
 select category,name,discount_percent from c where r =1 order by category;

-- 18
select name,count(*) from zepto group by name having count(*) >1;

-- 19
select category,avg(weight_in_gms) from zepto  group by category ;

-- 20
select category,count(out_of_Stock) 
from zepto  group by category ;

select category,round( 100*sum(case when out_of_Stock =TRUE then 1 else 0 end)/count(*),2) 
as p from zepto group by category having  ;


-- 31
SELECT name,category,available_quantity,discount_percent
FROM zepto
WHERE available_quantity > 5
AND discount_percent < 1
ORDER BY available_quantity DESC;

-- 32
SELECT category,SUM(available_quantity) AS total_inventory
FROM zepto
GROUP BY category
ORDER BY total_inventory DESC;

-- 33
WITH revenue AS (
SELECT name,category,discounted_selling_price * available_quantity AS revenue FROM zepto),
ranked AS (SELECT *,SUM(revenue) OVER(ORDER BY revenue DESC) AS running_total,SUM(revenue) OVER() AS total_revenue FROM revenue)
SELECT * FROM ranked WHERE running_total <= total_revenue * 0.70;

-- 34
SELECT category,AVG(discount_percent) AS avg_discount
FROM zepto
GROUP BY category
ORDER BY avg_discount DESC;

-- 35
SELECT name,mrp,discount_percent
FROM zepto
WHERE mrp > 1000
AND discount_percent < 10;

-- 37
SELECT name,category,discounted_selling_price
FROM zepto z WHERE discounted_selling_price >
(SELECT AVG(discounted_selling_price)
FROM zepto
WHERE category=z.category);

-- 38
WITH ranked AS
(
SELECT *,
RANK() OVER(PARTITION BY category
ORDER BY discounted_selling_price*available_quantity DESC) rnk FROM zepto)
SELECT *
FROM ranked
WHERE rnk<=3;

-- 39
SELECT name,
category,
availableQuantity,
discountPercent,
discountedSellingPrice
FROM zepto
WHERE availableQuantity>50
AND discountPercent<15
AND discountedSellingPrice>500;





















-- insert into zepto (Date) values{

-- rows between
 select name,sum(mrp) over(order by date rows between 1 preceding and unbounded following) as sales from zepto where mrp is not null; 
 
 -- running sum
  select date,sum(mrp) over( partition by (date) order by date rows between unbounded preceding and current row )as sales from zepto where mrp is not null; 

-- weekly sales
 select name,sum(mrp) over(order by date asc rows between 1 preceding and 6 following) as week_sales from zepto ; 


-- first values
select category,first_value(mrp) over(partition by category order by date) as fist from zepto ; 
-- last
select category,last_value(mrp) over(partition by category order by date) as fist from zepto ; 

 select category,avg(mrp) as cat from zepto group by category;
 
 select category,nth_value(mrp,5) over(partition by category order by date) as fist from zepto ; 

