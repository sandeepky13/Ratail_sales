SELECT * from retail_sales

--data cleaing

SELECT * from retail_sales
WHERE transactions_id is NULL
OR
sale_date is NULL
or
customer_id is NULL
or
gender is null
or
age is NULL
or 
category is null
or
quantity is null
or
price_per_unit is null
or
cogs is null
or 
total_sale is null;


--Data claning

DELETE FROM retail_sales
WHERE transactions_id is NULL
OR
sale_date is NULL
or
customer_id is NULL
or
gender is null
or
age is NULL
or 
category is null
or
quantity is null
or
price_per_unit is null
or
cogs is null
or 
total_sale is null;


--Data Analysis & Business Key Problem & Answer

--Q1.Write a SQL Query to retrive all column for sales made on '2022-11-05'


SELECT * from retail_sales
where sale_date='2022-11-05'


--Q2. WASQ to retrive all the transaction where the category is 'Clothing' and Quality sold is more than 4 in the month of Nov-2022

select * from retail_sales
where category ='Clothing' 
and
To_Char(sale_date,'yyyy-mm')='2022-11'
and
quantity>=4



--WASQ to calculate total_sale for each category
select sum(total_sale) as total_sales, category from retail_sales
group by category


--WASQ to find average age of customer who purchased items from the 'Buesty' category

SELECT round(avg(age),2) as average_age,category from retail_sales
where category='Beauty'
group by category


--Q5 WASQ to find all transaction where the total_sale is greater than 1000

SELECT * from retail_sales
where total_sale> 1000

--Q6 WQSQ to find the total number of transactions(transactions_id) made by each gender in each category
select category, gender, count(*) as total_trans
from retail_sales
group by category, gender
order by 1


--Q7 QASQ to calcutale the average sale for each month. find best selling month in each YEAR

select 
year,month,avg_sales from(
select 
extract(year from sale_date) as year, extract (month from sale_date)as month, 
avg(total_sale) as avg_sales,
rank() over(partition by extract (year from sale_date) order by avg(total_sale) DESC) as rank
from retail_sales
group by 1,2
)
as t1
where rank =1



-- WASQ to find the top 5 customers based on the highest total sales

select customer_id, sum(total_sale) as total_sale from retail_sales
group by customer_id
order by 2 desc
LIMIT 5


--Q9 WASQ to find the number of unique customer who purschased items from each category


SELECT count(distinct(customer_id)) as unique_customer ,category from retail_sales
GROUP by category





