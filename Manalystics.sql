--database sturcture
CREATE DATABASE SQL_Proj

CREATE TABLE  sales (
			sales_id INT PRIMARY KEY,
			customer_id INT,
			sales_date  DATE,
			sales_time TIME,
			gender VARCHAR(15),
			age INT,
			category VARCHAR(20),
			quantiy INT,
			price_per_unit FLOAT,
			cogs	FLOAT,
			total_sales FLOAT
);



select *
from sales

--database cleaning + exploration

select *
from sales
where  sales_id is null  or
	customer_id is null or
	sales_date is null or
	sales_time is null or
	gender is null or
	category is null or
	quantiy is null or
	price_per_unit is null or
	cogs is null or
	total_sales is null 


--remove nulls 

delete from sales
where  sales_id is null  or
	customer_id is null or
	sales_date is null or
	sales_time is null or
	gender is null or
	category is null or
	quantiy is null or
	price_per_unit is null or
	cogs is null or
	total_sales is null 

--check duplicates
select gender, count(*)
from sales
group by gender

select sales_id, count(*) total
from sales
group by sales_id
order by total desc

select category, count(*)
from sales
group by category

--data analysis
--1-Write a SQL query to retrieve all columns for sales made on '2022-11-05'
select count(*) as total
from sales
where sales_date='2022-11-05'

--2- Write a SQL query to find all transactions where the total_sale is greater than 1000

select distinct(sales_id) as total_sales
from sales
where total_sales >= 1000

--3-Write a SQL query to find the top 5 customers based on the highest total sales  
select distinct(customer_id), sum(total_sales)over(partition by customer_id)
from sales
order by 2 desc 
limit 5

-- 4- top category by revenue
select category , sum(total_sales)
from sales
group by category


-- 4- count per age (3 groups)
with tab as (select customer_id,age , case when age <=19 then 'young'
							  when  age  between 20 and 45 then 'middle'
							  when  age  >=46 then 'old' end as age_range
from sales  where age is not null)
select age_range , count(age_range) as total
from tab
group by age_range

--5- audiance target
select gender , count(*)
from sales
group by  1


--6- create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17)
select shifts, count(*)
from (
select sales_time  , case when sales_time <='12:00:00' then 'Morning'
						 when sales_time between '12:00:01' and '17:00:00' then 'Afternoon'
						  when sales_time >='17:00:01' then 'Evening' end as shifts
from sales
order by sales_time asc)
group  by shifts


--7- find the average age of customers who purchased items from the 'Beauty' category.:

select round(avg(age),2) as avg_age
from sales
where category='Beauty'


--8-  where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022:

with tab as (select * , to_char(sales_date ,'yyyy-mm')as date2
from sales) ,
tab2 as (select customer_id , sum(quantiy)over(partition by customer_id) as quantiy2
from tab
where date2 ='2022-11' and category ='Clothing'
order by 1)
select distinct(customer_id) cust_id ,quantiy2
from tab2 
where quantiy2 > 4


--9-total number of transactions (transaction_id) made by each gender in each category

select category , gender , count(*)as total_sales
from sales
group by category , gender
order by category 


--10-Write a SQL query to find the number of unique customers who purchased items from each category.:
select category , count(distinct(customer_id))
from sales
group by category

--11 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
with tab as (
select distinct(date2) as date_num , avg(total_sales)over(partition by date2 )  as avg_sales
from (select *,to_char(sales_date,'yyyy-mm')  as date2
from sales))
select date_num,round(avg_sales:: numeric,1)
from tab
order by 2 desc
