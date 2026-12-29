create database omnicart_analytics;
use omnicart_analytics;
select * from omnicart_orders ;
--  all sql qustions 

-- What is monthly sales performance?
-- Expected output Month, orders, gross sales, net sale
select date_format(order_date,"%Y-%m") as month ,count(order_id) as total_orders,
round(sum(calculated_gross_sales),2) as total_gross_sales,
round(sum(calculated_net_sales),2) as total_net_sales
from omnicart_orders  where order_date is not null 
and quantity_issue="Valid" and discount_issue="Valid"
group by month order by month;
-- highest revenue month
-- 2026-05	2964 orders,	16610051.49	gross sales , 14683079.67 net sales
-- lowest revenue month
-- 2025-02	2381 orders,	13078338.5	gross sals ,11586703.86 net sales

-- Which categories generate the most revenue?
-- show Category, revenue, units
select product_category,sum(quantity) as total_unit_sold,
count(distinct order_id) as total_orders,round(sum(calculated_net_sales),2) as total_revenue
 from omnicart_orders  where order_date is not null 
and quantity_issue="Valid" and discount_issue="Valid"
group by product_category order by total_revenue desc;
-- our top categories are  fashion and electronics also home and kitchen and lowest revenue categories are 
-- beauty sports and books specally books and sports 

--  Which 20 products generate the highest sales
-- Product, category, sales, rank
with products as 
(select product_id,product_category
,round(sum(calculated_net_sales),2) as total_revenue
from omnicart_orders  where order_date is not null 
and quantity_issue="Valid" and discount_issue="Valid"
group by product_category,product_id),
ranks as
(select * , rank() over(order by total_revenue desc) as ranks
from products )
select * from ranks
where ranks<=20 order by ranks,product_id;


-- Which brands generate the highest profit?
-- Brand, revenue, profit, margin
select brand,round(sum(calculated_net_sales),2) as total_revenue,
round(sum(calculated_profit),2) as total_profit,
round(round(sum(calculated_profit),2)/sum(calculated_net_sales)*100,2) as profit_percentage
from omnicart_orders 
where  order_date is not null 
and quantity_issue="Valid" and discount_issue="Valid"
group by brand order by profit_percentage desc;

-- What are the top 20 customers by spending?
-- Customer, orders, spending
with top_customers as 
(select customer_id,count(distinct order_id) as total_orders,
round(sum(calculated_net_sales),2) as total_spending
from omnicart_orders 
where  order_date is not null 
and quantity_issue="Valid" and discount_issue="Valid" and
order_status="Delivered" group by customer_id ),
ranks as
(select *,dense_rank() over(order by total_spending desc) as ranks
from top_customers )
select * from ranks
where ranks <=20 
order by ranks, customer_id;

-- Which cities generate the highest revenue?
-- City, orders, revenue
select city,count(distinct order_id) as total_orders,
round(sum(calculated_net_sales),2) as total_revenue
from omnicart_orders 
where  order_date is not null 
and quantity_issue="Valid" and discount_issue="Valid" and
order_status="Delivered" and city<>"Unknown" group by city order by total_revenue desc;


--  Which sales channel performs best?
-- Channel, revenue, AOV
with sales_channel as
(select sales_channel,round(sum(calculated_net_sales),2) as total_revenue,
count(distinct order_id) as total_orders
from omnicart_orders 
where  order_date is not null 
and quantity_issue="Valid" and discount_issue="Valid" and
order_status="Delivered" and sales_channel<>"Unknown" and sales_channel is not null group by sales_channel)
select *,round(total_revenue/total_orders,2) as average_order_value
from sales_channel   order by total_revenue desc;

--  What is the monthly order growth rate?
-- Month, revenue, growth %
with monthly_sales as
(select date_format(order_date,"%Y-%m") as current_month,
round(sum(calculated_net_sales),2) as current_revenue
from omnicart_orders 
where  order_date is not null 
and quantity_issue="Valid" and discount_issue="Valid" and
order_status="Delivered" group by current_month order by current_month),
monthly_growth as
(
select *,lag(current_revenue) over(order by current_month) as pre_revenue
from monthly_sales )
 select *,round((current_revenue-pre_revenue)/pre_revenue*100,2)
 as growth_percentage  from monthly_growth;
 
--  Business question: How many customers have placed more than one delivered order?
-- Expected output:customer_id, total_orders, total_spending
select customer_id,count(distinct order_id) as total_orders,
round(sum(calculated_net_sales),2) as total_spending
from omnicart_orders where quantity_issue="Valid"
 and discount_issue="Valid" and order_status="Delivered" and order_date is not null
 group by customer_id  having total_orders >1  order by total_orders desc;
 
-- What percentage of customers made more than one purchase?
-- Expected output:
-- - total_customers
-- - repeat_customers
-- - repeat_purchase_rate
with 
repeat_customers as
(
select customer_id,count(distinct order_id) as total_orders,
round(sum(calculated_net_sales),2) as total_spending
from omnicart_orders where quantity_issue="Valid"
 and discount_issue="Valid" and order_status="Delivered" and order_date is not null
 group by customer_id  having total_orders >1 
),
total_customers as
(
select count(distinct customer_id) as total_customers
from omnicart_orders where quantity_issue="Valid"
 and discount_issue="Valid" and order_status="Delivered" and order_date is not null
)
select t.total_customers,count(distinct r.customer_id) as repeat_customers,
round(count(distinct r.customer_id)/t.total_customers*100,2) as  repeat_purchase_rate
from total_customers t join repeat_customers r group by t.total_customers;

-- Payment Success Rate
-- Business question: What percentage of orders have successful payments?
-- Expected output:
-- - total_orders
-- - successful_payments
-- - failed_payments
-- - payment_success_rate
with 
payment_method as
(
select sum(case
when payment_status="Success" then 1 else 0 end )as total_sucessful_payments,
sum(case
when payment_status="Pending" then 1 else 0 end )as total_pending_payments,
sum(case
when payment_status="Failed" then 1 else 0 end )as total_failed_payments
from omnicart_orders where quantity_issue="Valid"
and discount_issue="Valid" and  order_date is not null
)
select (total_failed_payments+total_sucessful_payments+total_pending_payments)  as total_orders,
total_sucessful_payments,total_pending_payments,total_failed_payments,
round(total_sucessful_payments/(total_sucessful_payments + total_failed_payments) *100,2) as payment_sucess_rate
from payment_method ;


-- Return Rate
-- Business question: What percentage of orders were returned?
-- Expected output:
-- - total_orders
-- - returned_orders
with total_orders as
(
 select  count(distinct order_id) as total_orders from
 omnicart_orders where quantity_issue="Valid"
and discount_issue="Valid" and  order_date is not null
),
returned_orders as
(
    SELECT COUNT(DISTINCT order_id) AS total_returned_order
    FROM omnicart_orders
    WHERE quantity_issue = "Valid"
      AND discount_issue = "Valid"
      AND order_date IS NOT NULL
      AND order_status = "Returned"
)
select total_orders,total_returned_order,
round(total_returned_order/total_orders*100,2) as return_percentage
from total_orders join returned_orders;


-- What are the most common reasons for product returns?
-- Expected output:
-- - return_reason
-- - total_returns
-- - return_percentage
WITH return_summary AS
(
    SELECT
        return_reason,
        COUNT(DISTINCT order_id) AS total_returns
    FROM omnicart_orders
    WHERE order_status = "Returned"
      AND quantity_issue = "Valid"
      AND discount_issue = "Valid"
      AND order_date IS NOT NULL
      AND return_reason IS NOT NULL
      AND TRIM(return_reason) <> ''
    GROUP BY return_reason
)
SELECT
    return_reason,
    total_returns,
    ROUND(
        total_returns / SUM(total_returns) OVER () * 100,
        2
    ) AS return_percentage
FROM return_summary
ORDER BY total_returns DESC;



-- Delivery Time by City
-- Business question: Which cities have the highest average delivery time?
-- Required output:
-- 1. city
-- 2. average_delivery_days
select city, avg(datediff(delivery_date,order_date)) as avg_delivery_days
  FROM omnicart_orders
    WHERE order_status = "Delivered"
      AND quantity_issue = "Valid"
      AND discount_issue = "Valid"
      AND order_date IS NOT NULL  and LOWER(TRIM(city)) <> 'unknown'
      and delivery_date is not null
      group by city order by avg_delivery_days desc;


-- High-Sales, High-Return Products
-- Your final SQL business question.
-- Business question: Which products generate high sales but also have high return counts?
-- Expected columns:
-- - product_id
-- - total_sales
-- - total_orders
-- - returned_orders
-- - return_rate_percentage
WITH product_sales AS
(
    SELECT
        product_id,
        ROUND(SUM(calculated_net_sales), 2) AS total_sales,
        COUNT(DISTINCT order_id) AS total_orders
    FROM omnicart_orders
    WHERE quantity_issue = "Valid"
      AND discount_issue = "Valid"
      AND order_date IS NOT NULL
    GROUP BY product_id
),
product_returns AS
(
    SELECT
        product_id,
        COUNT(DISTINCT order_id) AS returned_orders
    FROM omnicart_orders
    WHERE quantity_issue = "Valid"
      AND discount_issue = "Valid"
      AND order_date IS NOT NULL
      AND order_status = "Returned"
    GROUP BY product_id
)

SELECT
    s.product_id,
    s.total_sales,
    s.total_orders,
    COALESCE(r.returned_orders, 0) AS returned_orders,
    ROUND(
        COALESCE(r.returned_orders, 0) / s.total_orders * 100,
        2
    ) AS return_rate_percentage
FROM product_sales s
LEFT JOIN product_returns r
    ON s.product_id = r.product_id
ORDER BY s.total_sales DESC;
