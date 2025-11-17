create table coffee_shop (
transaction_Id serial primary key,
transaction_Date date,
transaction_Time time,
transaction_Qty int,
store_Id int,
store_Location text,
product_Id int,
unit_Price numeric,
product_Category text,
product_Type text,
product_Detail text
);
select * from coffee_shop;
select count(*) as total_rows
from coffee_shop;
select min(transaction_Date) as start_date, max(transaction_Date) as end_date
from coffee_shop;
select sum(transaction_Qty) as total_items_sold
from coffee_shop;
select count(*) as total_HC_sold
from coffee_shop
where product_Type='Hot chocolate';
select store_Id, store_Location, sum(transaction_Qty*unit_Price) as revenue
from coffee_shop
group by store_Id, store_Location
order by revenue desc;
select store_Id, count(*) as total_transactions
from coffee_shop
group by store_Id
order by total_transactions desc;
select product_Type, sum(transaction_Qty) as qty_sold
from coffee_shop
group by product_Type
order by qty_sold desc;
select product_Category, sum(transaction_Qty) as qty_sold
from coffee_shop
group by product_Category
order by qty_sold desc;
select product_Detail, sum(transaction_Qty*unit_Price) as revenue
from coffee_shop
group by product_Detail
order by revenue desc;
select split_part(transaction_Date::text, ',', 1) as day_of_week,
       sum(transaction_Qty * unit_Price) as revenue
from coffee_shop
group by day_of_week
order by revenue desc;
select date_part('hour', transaction_Time::time) as hour, sum(transaction_Qty * unit_Price) as revenue
from coffee_shop
group by hour
order by hour;
select transaction_Id, transaction_Date, transaction_Time, transaction_Qty, unit_Price, (unit_Price*transaction_Qty) as sale_value
from coffee_shop
order by sale_value desc
limit 50;
select product_Id, count(*) as times_ordered
from coffee_shop
group by product_Id
order by times_ordered desc
limit 20;
select transaction_Id, sum (transaction_Qty) as total_items
from coffee_shop
group by transaction_Id
having sum(transaction_Qty)>3
order by total_items desc;
