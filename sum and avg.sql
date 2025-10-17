
select * from customer
select * from sales
select * from product

--running sum of sales

select order_id,sales,sum(sales)
over (order by order_id) as running_sum
from sales order by order_id

--running sum and avg of sales

select ship_mode,order_date,avg(sales)
over (partition by ship_mode order by order_date) as running_avg
from sales order by ship_mode,order_date

-- running sum and avg of qty

select order_id,order_date,cust_id,sum(qty)
over(partition by order_id,order_date order by cust_id) as running_sum
from ecom_data 
order by order_id,order_date,cust_id



select product_name,region,category,profit,avg(qty)
over(partition by product_name,region,profit order by category) as running_avg
from ecom_data 
order by product_name,region,profit


