# Sql_retail_sales
## Database Structure
- **Datebase creation**

- **Table creation**

```
CREATE DATABASE SQL_Proj;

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
```


## Data Cleaning and Exploration
- ### duplicated items

- ### Null values  
## Data Analysis
- The following SQL queries were developed to answer top business questions:
  
  *we answered 11 question you can check the SQL file above*
```

-- 4- count per age (3 groups)
with tab as (select customer_id,age , case when age <=19 then 'young'
							  when  age  between 20 and 45 then 'middle'
							  when  age  >=46 then 'old' end as age_range
from sales  where age is not null)
select age_range , count(age_range) as total
from tab
group by age_range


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


```
