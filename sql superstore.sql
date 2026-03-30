use superstore;

-- count of profit and loss 
select 
    profit_loss, count(*) as total_orders
from
    superstore
group by profit_loss;

-- loss product info 
select 
    *
from
    superstore
where
    profit_loss = 'Loss';
    
    
-- total profit by category 
select 
    Category, sum(Profit) as totalp
from 
    superstore
group by Category
order by totalp desc;


--  category count loss 
select 
    Category, COUNT(Sales) AS loss_orders
from
    superstore
where
    profit_loss = 'loss'
group by Category
order by  loss_orders desc;

-- profit and loss status  
select 
   product_name,
    Profit,
    case
        when Profit < 0 then  'Loss'
        else 'Profit'
    end as Status
from
    superstore;

-- count of profit by category 
select 
    Category, count(Sales) as profit_orders
from
    superstore
where 
    profit_loss = 'profit'
group by Category
order by profit_orders desc;


-- top 5 product having profit 
select  
    Product_Name, sum(Profit) as totalp
from
    superstore
group by Product_Name
order by totalp desc 
limit 5;


-- highest profitable product 
select 
    Product_Name, max(profit) as bhd
from
    superstore
group by Product_Name
order by bhd desc
limit 6;


-- loss product 
select 
    product_name, sum(profit) as bhd
from
    superstore
group by Product_Name
order by bhd asc
limit 6;

-- profit and sales by region 
select 
    Region,
    sum(Sales) as total_sales,
    sum(Profit) as total_profit
from
    superstore
group by Region
order by total_profit asc;


-- sales trend monthly 
select  
    year(Order_Date) as year,
    month(Order_Date) as month,
    sum(Sales) as total_sales
from
    superstore
group by year , month
order by year , month DESC limit 5;

-- extras 

select year(Order_Date) from superstore;
SELECT 
    YEAR(Order_Date) AS year,
    COUNT(*) AS total_orders
FROM superstore
GROUP BY year
ORDER BY year;
