SELECT * FROM customer_analysis.`diwali sales data`;

RENAME TABLE`diwali sales data` TO diwali_sales;
select * from diwali_sales ;

SELECT * FROM diwali_sales
where State = "Maharashtra"
Order by Amount desc;

SELECT Cust_name, sum(Amount) as total_amount
from diwali_sales
group by Cust_name
order by total_amount desc
limit 10;

SELECT Product_Category, avg(Amount) Avg_Amount
from diwali_sales
group by Product_Category
order by Avg_Amount desc;

SELECT Occupation,  count(Orders) as total_orders
from diwali_sales
group by Occupation 
Order by total_orders desc
;



SELECT 'Age Group', sum(Amount) as total_amount
from diwali_sales
group by 'Age Group';

-- top 3 product

SELECT Occupation, sum(Amount) as total_sales
from diwali_sales
where Product_Category = 'Furniture'
group by Occupation
order by total_sales desc
limit 5 ;

-- List customers who have placed more than 3 orders but have a total spend below the average spend
SELECT * FROM diwali_sales;

SELECT Cust_name, sum(Orders) as total_orders, sum(Amount) as total_amount
from diwali_sales
group by Cust_name
having	total_orders > 3 AND total_amount < ( SELECT avg(Amount) from diwali_sales);

-- Display the percentage share of each product category in total sales amount

SELECT Product_Category, 
round(100 * sum(Amount) / (SELECT SUM(Amount) from diwali_sales),2)
as percent_share
from diwali_sales
group by Product_Category ;

-- Find the best-performing state in each zone (highest sales amount per zone)

SELECT Zone, State, sum(Amount) as state_sales
from diwali_sales d1
group by Zone, State
having sum(Amount) = (
select max(state_total) 
from (
SELECT Zone AS Z, State AS S, sum(Amount) as state_total
from diwali_sales d2
where d1.Zone = d2.Zone
group by Zone, State
) subquery
);


-- List the occupations and product categories where average order value exceeds the zone average:

SELECT Zone, Occupation, Product_Category, AVG(Amount) AS avg_order
from diwali_sales
group by Zone, Occupation, Product_Category
having avg_order > (select avg(Amount) FROM diwali_sales)
order by avg_order desc;

-- Show customers who have purchased from more than 2 different product categories:

SELECT Cust_name, count(distinct Product_Category) as product_category
from diwali_sales
group by Cust_name
having count(distinct Product_Category) > 2
order by Product_Category desc 
limit 10;

-- Rank all states based on their total sales using window functions:

select State, sum(Amount) as total_sales,
RANK () OVER( order by sum(Amount) desc) as state_rank
from diwali_sales
group by State
order by total_sales desc;

-- Identify occupations whose average order value is above the overall average:

SELECT Occupation, AVG(Amount) AS AvgOrderValue
FROM diwali_sales
GROUP BY Occupation
HAVING AVG(Amount) > ROUND((SELECT AVG(Amount) FROM diwali_sales), 2)
ORDER BY AvgOrderValue DESC;

Select * from diwali_sales;
-- 1. High-Value Customers
SELECT Cust_name, SUM(Amount) as total_spend
from diwali_sales
group by Cust_name
having total_spend > 100000
order by total_spend desc
limit 10;

-- 2. Most Popular Product Categories

SELECT Product_Category, count(*) as total_sales
from diwali_sales
group by Product_Category
order by total_sales desc
limit 10;

-- 3. Demographic Distribution (Gender & Age)

Select Gender, 
round(avg(Age), 2) as avg_age, count(*) total_cust
from diwali_sales
group by Gender, Age
order by total_cust desc;
 
 -- 4. Region Sales Performance
Select Zone, State, sum(Amount) as sales_amount
from diwali_sales
group by Zone, State
order by sales_amount desc;

Select * from diwali_sales;
-- 5. Repeat Purchase Rate

Select Cust_name, count(distinct Product_ID) AS num_of_cust, sum(Orders) as total_orders
from diwali_sales
group by Cust_name
having total_orders > 1;

-- 6. Average Spend Per Occupation

SELECT Occupation, 
ROUND(avg(Amount),2) as avg_spend
from diwali_sales
group by Occupation
order by avg_spend desc;

-- 7. Festive Effect on Orders

select Product_Category, sum(Orders) as Festive_orders
from diwali_sales
group by Product_Category
order by Festive_orders desc;

-- 8. Customer Segmentation by Marital Status
SELECT Marital_Status, 
ROUND(AVG(Amount), 2) AS AvgOrderAmount, 
COUNT(*) AS Num_Transaction
FROM diwali_sales
GROUP BY Marital_Status;

-- 9. Top States for Each Product Category
 
 Select (Product_Category), State, sum(Amount) as state_sales
 from diwali_sales
 group by (Product_Category), State
 order by Product_Category,state_sales desc
 ;

-- 10. Customers With Declining Purchases

SELECT Cust_name, MAX(Age) AS Latest_age, SUM(Orders) AS total_orders
FROM diwali_sales
WHERE Orders < 2
GROUP BY Cust_name
ORDER BY total_orders ASC;













