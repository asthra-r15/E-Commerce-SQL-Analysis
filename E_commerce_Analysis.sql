use ecommerce_db;
show tables;
select * FROM CUSTOMERS;
SELECT * FROM GEOLOCATION;
SELECT * FROM ORDER_ITEMS;
SELECT * FROM ORDERS;
SELECT * FROM ORDER_REVIEWS;

-- CUSTOMER ANALYSIS

## How many unique customer records are present?
SELECT COUNT(DISTINCT(CUSTOMER_UNIQUE_ID)) AS UNIQUE_CUSTOMERS FROM CUSTOMERS;

## Which state has the highest number of customers?
SELECT CUSTOMER_STATE,COUNT(*) AS TOTAL_CUSTOMERS FROM CUSTOMERS GROUP BY CUSTOMER_STATE ORDER BY TOTAL_CUSTOMERS DESC LIMIT 5;
## Business Insight: Helps identify the geographical regions with the largest customer presence.

## Which customers have placed multiple orders?
SELECT C.CUSTOMER_UNIQUE_ID,COUNT(O.ORDER_ID) AS TOTAL_ORDER FROM CUSTOMERS C INNER JOIN 
ORDERS O ON C.CUSTOMER_ID=O.CUSTOMER_ID GROUP BY C.CUSTOMER_UNIQUE_ID HAVING COUNT(O.ORDER_ID) >1 ORDER BY TOTAL_ORDER DESC;
## Business Insight: Helps identify repeat customers and understand customer purchasing behaviour. 

## Which city has the highest number of customers?
SELECT CUSTOMER_CITY,CUSTOMER_STATE,COUNT(*) AS TOTAL_CUSTOMERS FROM CUSTOMERS 
group by CUSTOMER_CITY, CUSTOMER_STATE ORDER BY COUNT(*) DESC;

## What is the average number of orders per customer?
SELECT COUNT(O.ORDER_ID) / COUNT(DISTINCT(C.CUSTOMER_UNIQUE_ID)) AS AVG_ORDER_PER_CUS FROM CUSTOMERS C 
INNER JOIN ORDERS O ON C.CUSTOMER_ID=O.CUSTOMER_ID ORDER BY AVG_ORDER_PER_CUS DESC;
## Business Insight: Helps understand the average purchase frequency of customers on the platform.

## Which cities have the highest number of orders?
SELECT C.CUSTOMER_CITY, COUNT(*) AS TOTAL_ORDERS FROM ORDERS O INNER JOIN CUSTOMERS C ON 
C.CUSTOMER_ID=O.CUSTOMER_ID GROUP BY C.CUSTOMER_CITY ORDER BY TOTAL_ORDERS DESC LIMIT 10;

-- SALES AND REVENUE ANALYSIS

## What is the total revenue generated from the product sales?
SELECT SUM(PRICE) AS REVENUE FROM ORDER_ITEMS;
## Business insight: Helps determine the overall sales revenue generated through product transactions.

## Which month generate the highest revenue?
SELECT MONTHNAME(STR_TO_DATE(O.ORDER_PURCHASE_TIMESTAMP,'%d-%m-%Y %H:%i')) AS MONTH_NAME,SUM(OI.PRICE) AS REVENUE FROM ORDERS O 
INNER JOIN ORDER_ITEMS OI ON O.ORDER_ID=OI.ORDER_ID GROUP BY MONTH_NAME ORDER BY REVENUE DESC;
## Business insight: Identifies high performing and low performing months, helping the business understand its monthly sales patterns.

## What is the purchase timestamp recorded for each order?
SELECT ORDER_PURCHASE_TIMESTAMP FROM ORDERS;

## What is the structure of order table?
DESC ORDERS;

## What is the average combined product price and freight value per order item?
SELECT AVG(PRICE+FREIGHT_VALUE) AS AVG_ITEM_COST FROM ORDER_ITEMS;

SELECT * FROM ORDER_PAYMENTS;

## Which payment methods are most frequently used by the customers?
SELECT PAYMENT_TYPE, COUNT(*) AS TOTAL_ORDER FROM ORDER_PAYMENTS GROUP BY PAYMENT_TYPE ORDER BY TOTAL_ORDER DESC;

## How does monthly revenue compared with the number of delivered orders?
WITH MONTHLY_REVENUE AS(SELECT MONTHNAME(STR_TO_DATE(ORDER_PURCHASE_TIMESTAMP,'%d-%m-%Y %H:%i')) AS ORDER_MONTH,ROUND(SUM(OI.PRICE),2) AS REVENUE,
COUNT(DISTINCT O.ORDER_ID) AS TOTAL_ORDERS FROM ORDERS O INNER JOIN ORDER_ITEMS OI ON O.ORDER_ID=OI.ORDER_ID WHERE O.ORDER_STATUS="DELIVERED"
GROUP BY ORDER_MONTH ORDER BY REVENUE)
## Business insight: Helps understand how monthly revenue changes in relation to delivered order volume.

SELECT * FROM MONTHLY_REVENUE;

-- PRODUCT ANALYSIS

## Which product categories generate highest revenue?
SELECT P.PRODUCT_CATEGORY_NAME, SUM(OI.PRICE) AS REVENUE FROM PRODUCTS P INNER JOIN ORDER_ITEMS OI ON P.PRODUCT_ID = OI.PRODUCT_ID 
GROUP BY PRODUCT_CATEGORY_NAME ORDER BY REVENUE DESC; 
/* Business Insight: Identifies the categories contributing the most to overall sales revenue and helps business prioritize high performing
product categories. */

## Which product categories has the highest number of order items?
SELECT P.PRODUCT_CATEGORY_NAME,COUNT(*) AS TOTAL_ORDERS FROM PRODUCTS P INNER JOIN ORDER_ITEMS OI ON P.PRODUCT_ID=OI.PRODUCT_ID 
GROUP BY P.PRODUCT_CATEGORY_NAME ORDER BY TOTAL_ORDERS DESC;

## What are the 10 most frequently purchased products?
SELECT PRODUCT_ID,COUNT(*) AS TOTAL_SOLD FROM ORDER_ITEMS GROUP BY PRODUCT_ID ORDER BY TOTAL_SOLD DESC LIMIT 10;
## Business Insight: Identifies frequently purchased products, helping businesses understand customer demand and plan inventory accordingly.

## Which product generate the highest revenue?
SELECT PRODUCT_ID,SUM(PRICE) AS REVENUE FROM ORDER_ITEMS GROUP BY PRODUCT_ID ORDER BY REVENUE LIMIT 1;

## Which product generates lowest revenue?
SELECT OI.PRODUCT_ID,P.PRODUCT_CATEGORY_NAME,SUM(PRICE) AS REVENUE FROM PRODUCTS P INNER JOIN ORDER_ITEMS OI ON P.PRODUCT_ID=OI.PRODUCT_ID
GROUP BY OI.PRODUCT_ID,P.PRODUCT_CATEGORY_NAME ORDER BY SUM(PRICE) ASC LIMIT 1;

## How do product categories rank based on their revenue?
WITH CATEGORY_REVENUE AS (SELECT PC.PRODUCT_CATEGORY_NAME_ENGLISH AS CATEGORY,ROUND(SUM(OI.PRICE),2) AS REVENUE,COUNT(DISTINCT OI.ORDER_ID) AS
TOTAL_ORDERS FROM ORDER_ITEMS OI INNER JOIN PRODUCTS P ON OI.PRODUCT_ID=P.PRODUCT_ID LEFT JOIN PRODUCT_CATEGORY_NAME_TRANSLATION PC ON
P.PRODUCT_CATEGORY_NAME=PC.PRODUCT_CATEGORY_NAME GROUP BY CATEGORY)

SELECT CATEGORY,REVENUE,TOTAL_ORDERS,RANK() OVER(ORDER BY REVENUE DESC) AS RANK_NO,DENSE_RANK() OVER(ORDER BY REVENUE DESC) AS DENSE_RANK_NO,
ROW_NUMBER() OVER(ORDER BY REVENUE DESC) AS ROW_NO FROM CATEGORY_REVENUE;
 ## Business Insight: Helps compare category performance and identify the highest-revenue categories.
 
 -- SELLER ANALYSIS
 
 ## Who are the top 10 sellers based on revenue?
 SELECT SELLER_ID, SUM(PRICE) AS REVENUE FROM ORDER_ITEMS GROUP BY SELLER_ID ORDER BY REVENUE DESC LIMIT 10;
 ## Business Insight: Identifies the sellers contributing the most revenue to the platform and helps evaluate seller performance.
 
 ## Which seller have the highest number of orders?
 SELECT SELLER_ID,COUNT(ORDER_ID) AS TOTAL_ORDERS FROM ORDER_ITEMS GROUP BY SELLER_ID ORDER BY TOTAL_ORDERS DESC LIMIT 10;
 
 ## What is the average revenue generated per seller?
 SELECT AVG(REVENUE) AS AVG_REVENUE FROM(
 SELECT SELLER_ID, SUM(PRICE) AS REVENUE FROM ORDER_ITEMS GROUP BY SELLER_ID) AS SELLER_TOTAL;
 
 ## How does seller revenue and order performance vary across states?
 WITH SELLER_REVENUE AS(SELECT S.SELLER_STATE,S.SELLER_ID,ROUND(SUM(OI.PRICE),2) AS REVENUE,COUNT(DISTINCT OI.ORDER_ID) AS TOTAL_ORDERS 
 FROM ORDER_ITEMS OI INNER  JOIN SELLERS S ON OI.SELLER_ID=S.SELLER_ID GROUP BY SELLER_STATE,S.SELLER_ID)
 
 SELECT * FROM SELLER_REVENUE;
 
 ## Which seller has the highest on-time delivery percentage? 
 SELECT OI.SELLER_ID,COUNT(*) AS TOTAL_ORDERS,SUM(CASE WHEN O.ORDER_DELIVERED_CUSTOMER_DATE<=O.ORDER_ESTIMATED_DELIVERY_DATE THEN 1 ELSE 0 END)
 AS ON_TIME_ORDERS,ROUND(SUM(CASE WHEN O.ORDER_DELIVERED_CUSTOMER_DATE<=O.ORDER_ESTIMATED_DELIVERY_DATE THEN 1 ELSE 0 END)*100.0/COUNT(*),2)
 AS ON_TIME_PERCENTAGE FROM ORDERS O INNER JOIN ORDER_ITEMS OI ON O.ORDER_ID=OI.ORDER_ID WHERE O.ORDER_DELIVERED_CUSTOMER_DATE IS NOT NULL
 GROUP BY OI.SELLER_ID ORDER BY ON_TIME_PERCENTAGE DESC;
 ## Business Insight: Identifies sellers with better delivery performance and helps evaluate their reliability in fulfilling customer orders.
 
 -- ORDER AND DELIVERY ANALYSIS
 
 ## What is the average delivery date?
 SELECT AVG(order_purchase_timestamp-ORDER_DELIVERED_CUSTOMER_DATE) AS AVG_DELIVERY_TIME FROM ORDERS;
 
 ## How many orders are placed on each purchase date?
 SELECT DATE(STR_TO_DATE(ORDER_PURCHASE_TIMESTAMP,'%d-%m-%Y %H:%i')) AS DATE,COUNT(*) AS TOTAL_ORDERS FROM ORDERS 
GROUP BY DATE ORDER BY TOTAL_ORDERS DESC;
 
 ## How many orders were delivered late than the estimated delivery dates?
 SELECT COUNT(DATE_DIFF) AS TOTAL_ORDERS_DELIVERED_DATE FROM(
 SELECT ORDER_ESTIMATED_DELIVERY_DATE-ORDER_DELIVERED_CUSTOMER_DATE AS DATE_DIFF FROM ORDERS 
 WHERE (ORDER_ESTIMATED_DELIVERY_DATE-ORDER_DELIVERED_CUSTOMER_DATE)<0) AS T;
 
 ## what percentage of total orders were cancelled?
 SELECT ROUND(SUM(CASE WHEN ORDER_STATUS="CANCELED" THEN 1 ELSE 0 END)*100.0/COUNT(*),2) AS TOTAL_ORDERS_CANCELLED_PERCENTAGE FROM ORDERS;
 ## Business Insight: Helps evaluate order cancellation rate and potential issues that affect the order fulfilment.
 
 ## How many dates earlier or later were orders delivered compared with the estimated dates?
 SELECT ORDER_ID,CAST(STR_TO_DATE(ORDER_DELIVERED_CUSTOMER_DATE,'%d-%m-%Y %H:%i') AS DATETIME) AS DELIVERY_DATE,
CAST(STR_TO_DATE(ORDER_ESTIMATED_DELIVERY_DATE,'%d-%m-%Y %H:%i') AS DATETIME) AS ESTIMATED_DATE,
CAST(STR_TO_DATE(ORDER_DELIVERED_CUSTOMER_DATE,'%d-%m-%Y %H:%i') AS DATETIME)-
CAST(STR_TO_DATE(ORDER_ESTIMATED_DELIVERY_DATE,'%d-%m-%Y %H:%i') AS DATETIME) 
AS DIFF_DATE FROM ORDERS WHERE ORDER_STATUS="DELIVERED";
## Business Insight: Helps evaluate delivery accuracy and understand how frequently orders meet their estimated delivery dates.
 
 ## Which customer state has the longest estimated delivery times?
 SELECT C.CUSTOMER_STATE,ROUND(AVG(O.ORDER_ESTIMATED_DELIVERY_DATE-O.ORDER_PURCHASE_TIMESTAMP),2) AS AVG_DELIVERY_DATE,
 COUNT(*) AS TOTAL_ORDER FROM CUSTOMERS C INNER JOIN ORDERS O ON C.CUSTOMER_ID=O.CUSTOMER_ID 
 WHERE O.ORDER_STATUS="DELIVERED" AND O.ORDER_DELIVERED_CUSTOMER_DATE IS NOT NULL GROUP BY C.CUSTOMER_STATE ORDER BY AVG_DELIVERY_DATE DESC;
 ## Business Insight: Helps identify geographical regions where estimated delivery times are longer.
 
## How does the delivery performance vary across different years and months?
 SELECT YEAR(STR_TO_DATE(ORDER_PURCHASE_TIMESTAMP,'%d-%m-%Y %H:%i')) AS YEAR,MONTHNAME(STR_TO_DATE(ORDER_PURCHASE_TIMESTAMP,'%d-%m-%Y %H:%i'))
AS MONTH,AVG(CAST(STR_TO_DATE(ORDER_DELIVERED_CUSTOMER_DATE,'%d-%m-%Y %H:%i') AS DATETIME)-
CAST(STR_TO_DATE(ORDER_ESTIMATED_DELIVERY_DATE,'%d-%m-%Y %H:%i') AS DATETIME))
AS DIFF_DATE FROM ORDERS WHERE ORDER_STATUS="DELIVERED" AND ORDER_DELIVERED_CUSTOMER_DATE!=""
GROUP BY YEAR,MONTH ORDER BY YEAR,MONTH DESC;
## Business Insight: Helps identify monthly delivery patterns and periods with higherdelivery delays.

## Which orders took longer than the average delivery delay for their respective month?
SELECT ORDER_ID,YEAR,MONTH,DELIVERY_DATE,ESTIMATED_DATE,DATE_DIFF,AVG_MONTH_DIFF FROM(
SELECT ORDER_ID,YEAR,MONTH,DELIVERY_DATE,ESTIMATED_DATE,ESTIMATED_DATE-DELIVERY_DATE AS DATE_DIFF,
AVG(ESTIMATED_DATE-DELIVERY_DATE) OVER(partition by YEAR,MONTH) AS AVG_MONTH_DIFF FROM(
SELECT ORDER_ID,YEAR(STR_TO_DATE(ORDER_PURCHASE_TIMESTAMP,'%d-%m-%Y %H:%i')) AS YEAR,
MONTHNAME(STR_TO_DATE(ORDER_PURCHASE_TIMESTAMP,'%d-%m-%Y %H:%i')) AS MONTH,
CAST(STR_TO_DATE(ORDER_DELIVERED_CUSTOMER_DATE,'%d-%m-%Y %H:%i') AS DATETIME) AS DELIVERY_DATE,
CAST(STR_TO_DATE(ORDER_ESTIMATED_DELIVERY_DATE,'%d-%m-%Y %H:%i') AS DATETIME) AS ESTIMATED_DATE
FROM ORDERS WHERE ORDER_STATUS="DELIVERED" AND ORDER_DELIVERED_CUSTOMER_DATE!="")S)T WHERE DATE_DIFF<AVG_MONTH_DIFF;
 ## Business Insight: Helps identify usually delayed orders compared with the delivery performance of other orders in the same month.
 
 -- CUSTOMER REVIEW ANALYSIS
 
 ## What is the average customer review score?
 SELECT AVG(REVIEW_SCORE) AS AVG_REVIEW_SCORE FROM ORDER_REVIEWS;

## Is there any relationship between delivery delays and customer review score?
SELECT CASE WHEN O.ORDER_DELIVERED_CUSTOMER_DATE <=O.ORDER_ESTIMATED_DELIVERY_DATE THEN "ON TIME" ELSE "LATE" END AS DELIVERY_STATUS,
ROUND(AVG(R.REVIEW_SCORE),2) AS AVG_REVIEW,COUNT(*) AS TOTAL_ORDERS FROM ORDERS O INNER JOIN ORDER_REVIEWS R ON O.ORDER_ID=R.ORDER_ID
GROUP BY DELIVERY_STATUS;
## Business Insight: Helps understand whether delivery delays are associated with lower customer satisfaction.

## How many orders received low customer review scores(below 3)?
SELECT R.REVIEW_SCORE AS RATINGS,COUNT(*) AS TOTAL_ORDERS FROM ORDERS O INNER JOIN ORDER_REVIEWS R ON O.ORDER_ID=R.ORDER_ID 
WHERE REVIEW_SCORE < 3 GROUP BY RATINGS;
## Business Insight: Helps identify customer dissatisfaction and potential problems with products or services.

## Which month received the highest number of 5-star reviews?
SELECT MONTHNAME(STR_TO_DATE(O.ORDER_PURCHASE_TIMESTAMP,'%d-%m-%Y %H:%i')) AS MONTH, COUNT(*) AS 5_STAR_REVIEW FROM 
ORDERS O INNER JOIN ORDER_REVIEWS R ON O.ORDER_ID=R.ORDER_ID WHERE REVIEW_SCORE='5' GROUP BY MONTH ORDER BY 5_STAR_REVIEW DESC;
## Business Insight: Helps identify periods with higher positive customer feedback and satisfaction.

## How does the average customer review score vary across different months?
SELECT MONTHNAME(STR_TO_DATE(O.ORDER_PURCHASE_TIMESTAMP,'%d-%m-%Y %H:%i')) AS MONTH, 
ROUND(AVG(R.REVIEW_SCORE),2) AS AVG_REVIEW, COUNT(*) AS TOTAL_ORDERS FROM 
ORDERS O INNER JOIN ORDER_REVIEWS R ON O.ORDER_ID=R.ORDER_ID GROUP BY MONTH ORDER BY AVG_REVIEW DESC;