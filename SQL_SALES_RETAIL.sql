SELECT * FROM [SQL - Retail Sales Analysis]

--2.DATA CELANING--

SELECT * 
FROM [SQL - Retail Sales Analysis]
WHERE TRANSACTIONS_ID IS NULL
       OR SALE_DATE IS NULL
       OR CUSTOMER_ID IS NULL
       OR GENDER IS NULL
       OR AGE IS NULL
       OR CATEGORY IS NULL
       OR PRICE_PER_UNIT IS NULL
       OR QUANTIY IS NULL
       OR COGS IS NULL
       OR TOTAL_SALE IS NULL;

--DELETE ROWS CONTAINING NULL VALUES OR BLANK STRINGS--IN TEXT COLUMNS

DELETE
FROM [SQL - Retail Sales Analysis]
WHERE TRANSACTIONS_ID IS NULL
       OR SALE_DATE IS NULL
       OR CUSTOMER_ID IS NULL
       OR GENDER IS NULL
       OR AGE IS NULL
       OR CATEGORY IS NULL
       OR PRICE_PER_UNIT IS NULL
       OR QUANTIY IS NULL
       OR COGS IS NULL
       OR TOTAL_SALE IS NULL;

----COUNT THE TRANSCTION_ID--
 
SELECT COUNT(TRANSACTIONS_ID) FROM [SQL - Retail Sales Analysis]


---TO FIND UNIQUE VALUES IN GENDER COLUMN-----

SELECT DISTINCT(GENDER) FROM [SQL - Retail Sales Analysis]


--REPLACE M WITH MALE IN GENDER COLUMN--
UPDATE [SQL - Retail Sales Analysis]
SET GENDER = 'Male'
WHERE GENDER ='M'

---REPLACE F WITH FEMALE IN GENDER COLUMN-----

UPDATE [SQL - Retail Sales Analysis]
SET GENDER = 'Female'
WHERE GENDER = 'F'

--VERIFY CLEANED DATA----

SELECT * FROM [SQL - Retail Sales Analysis]

--TASK-1---
---Retrieve all sales transactions made on 5th November 2022.---

SELECT * 
FROM [SQL - Retail Sales Analysis]
WHERE sale_date='2022-11-5';
 
---TASK-2-----
---Retrieve clothing transactions with quantity greater than 2 during November 2022.---

SELECT * 
FROM [SQL - Retail Sales Analysis]
WHERE category = 'CLOTHING' 
AND quantiy > 2 
AND  SALE_DATE BETWEEN '2022-11-01' AND '2022-11-30'
ORDER BY quantiy


----TASK-3-----
---Calculate total sales revenue and total transactions for each product category.-----
SELECT  CATEGORY,
SUM(TOTAL_SALE) AS TOTAL_SALES, 
COUNT(TRANSACTIONS_ID) AS TOTAL_TRANSACTIONS
FROM [SQL - Retail Sales Analysis]
GROUP BY category


----TASK-4-------
--Find the average age of customers purchasing products from the Beauty category.

SELECT  AVG(AGE) AS BEAUTY_AVG
FROM [SQL - Retail Sales Analysis]
WHERE category = 'BEAUTY'


----TASK-5-------
---Retrieve all transactions where total sales exceed 1,000.
SELECT  * 
FROM [SQL - Retail Sales Analysis]
WHERE total_sale > 1000
ORDER  BY TOTAL_SALE DESC

----TASK-6----
-----Calculate the total number of transactions by gender and product category.

SELECT  GENDER,CATEGORY,COUNT(TRANSACTIONS_ID) AS TOTAL_TRANS
FROM [SQL - Retail Sales Analysis]
GROUP BY GENDER , CATEGORY
ORDER BY GENDER


----TASK-7----
---Calculate monthly sales for each year and identify the best-selling month.

WITH MONTH_SALES AS
(  
  SELECT 
        YEAR(SALE_DATE) AS YEAR_S,
        MONTH(SALE_DATE) AS MONTH_S,
        SUM(TOTAL_SALE) AS TOTAL_SALES
        FROM [SQL - Retail Sales Analysis]
        GROUP BY YEAR(SALE_DATE),MONTH(SALE_DATE)
),
RANKED_MONTH AS
(
  SELECT *,
     RANK() OVER(PARTITION BY YEAR_S ORDER BY TOTAL_SALES DESC) AS RN
     FROM MONTH_SALES
)
SELECT YEAR_S,MONTH_S,TOTAL_SALES FROM 
RANKED_MONTH
WHERE RN =1
ORDER BY YEAR_S

        


----TASK-8-----
-----Identify the top 5 customers based on total sales.

  select TOP 5 customer_id,
          sum(total_sale) as total_sal
          from [SQL - Retail Sales Analysis]
          group by customer_id
          order by total_sal desc
          

---TASK-9-----
----Calculate the number of unique customers for each product category.--

SELECT category, COUNT(DISTINCT(CUSTOMER_ID)) AS UNIQUE_CUSTOMERS
FROM [SQL - Retail Sales Analysis]
GROUP BY category


----TASK10----
---Categorize transactions into Morning, Afternoon, and Evening shifts and count orders in each shift.
 SELECT 
 CASE 
     WHEN SALE_TIME < '12:00:00' THEN 'MORNING'
     WHEN SALE_TIME < '18:00:00' THEN 'AFTERNOON'
     ELSE 'EVENING'
     END AS SHIFT,
     COUNT(*) AS TOTAL_ORDERS
     FROM [SQL - Retail Sales Analysis]
      GROUP BY 
      CASE 
        WHEN SALE_TIME < '12:00:00' THEN 'MORNING'
        WHEN SALE_TIME < '18:00:00' THEN 'AFTERNOON'
        ELSE 'EVENING'
      END
          
       -----------------------OR-------------------------

WITH SHIFT_DATA AS
(
SELECT 
   CASE
       WHEN SALE_TIME < '12:00:00' THEN 'MORNING'
       WHEN SALE_TIME <'18:00:00' THEN 'AFTERNOON'
       ELSE 'EVENING'
    END AS SHIFT
    FROM [SQL - Retail Sales Analysis]
)
SELECT SHIFT,COUNT(*) AS TOTAL_ORDERS
FROM SHIFT_DATA
GROUP BY SHIFT
    
    
    


     





