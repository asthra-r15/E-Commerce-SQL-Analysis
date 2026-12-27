E-Commerce Data Analysis – Business Insights

1.Customer Analysis

1.1 Top 5 Customer States

Business Question: Which states have the highest number of customers?

Analysis: Customer distribution was analysed by grouping customers according to their state and counting distinct customers.

Result: The top five states were:

- SP	41746
- RJ	12852
- MG	11635
- RS	5466
- PR	5045

Business Insight: The results identify the states with the largest customer base. Businesses can use this information to understand their major markets and plan regional marketing strategies.

1.2 Repeat Customers

Business Question: How many customers have placed more than one order?

Analysis: Customers were grouped using their unique customer identifiers, and customers with more than one order were identified.

Result: 76 customers placed more than one order.

Business Insight: Repeat customers indicate customer retention and continued engagement. This information can help businesses evaluate loyalty and develop strategies to encourage repeat purchases.

1.3 Average Orders per Customer

Business Question: What is the average number of orders placed by each customer?

Analysis: The total number of orders was compared with the number of distinct customers to calculate the average orders per customer.

Result: The average number of orders per customer was 1.0054.

Business Insight: This metric helps evaluate purchasing frequency. A higher average indicates that customers are placing orders repeatedly, while a lower average may indicate opportunities to improve customer retention.

2. Sales and Revenue Analysis

2.1 Total Revenue

Business Question: What is the total revenue generated from product sales?

Analysis: The total product revenue was calculated by summing the price values from the order items table.

Result: Total revenue generated was ₹1328391.0899999496.

Business Insight: This value represents the overall product sales revenue in the dataset and provides a baseline for evaluating business performance.

2.2 Monthly Revenue Trend

Business Question: Which months generate the highest revenue?

Analysis: Revenue was grouped by month using the order purchase date to identify monthly sales patterns.

Result:

- Highest revenue month: September - ₹ 8471.769999999999
- Lowest revenue month: December - ₹ 1683.66

Business Insight: Monthly revenue analysis helps identify high-performing and low-performing periods. Businesses can use these trends to plan promotions, inventory and sales strategies.

2.3 Average Combined Product Price and Freight

Business Question: What is the average combined product price and freight value per order item?

Analysis: The average of product price and freight value was calculated using the order items table.

Result: The average combined price and freight value was ₹140.21664075212573 per order item.

Business Insight: This metric provides an estimate of the average combined product and freight cost at the order-item level. It can help businesses understand the contribution of shipping costs to customer spending.

2.4 Popular Payment Methods

Business Question: Which payment methods are most frequently used by customers?

Analysis: Payment records were grouped by payment type and counted to identify the most frequently recorded payment methods.

Result:

- Most frequently used payment method: credit_card	
- Number of payment records: 5048

Business Insight: Understanding customer payment preferences helps businesses evaluate the popularity of different payment methods and improve the convenience of the checkout process.

2.5 Monthly Revenue and Delivered Orders

Business Question: How does monthly revenue compare with the number of delivered orders?

Analysis: Monthly revenue was compared with the total number of delivered orders to understand the relationship between sales performance and order fulfilment.

Result:

- Highest monthly revenue: December – ₹1558.04
- Highest number of delivered orders: May – 42

Business Insight: Comparing revenue with delivered orders helps identify whether higher order volumes correspond to higher revenue. It also provides a broader view of monthly business performance.

3. Product Analysis

3.1 Revenue by Product Category

Business Question: Which product categories generate the highest revenue?

Analysis: Product revenue was grouped by category to identify the highest revenue-generating categories.

Result:

- Top revenue-generating category: pcs	
- Revenue generated: ₹599

Business Insight: Identifying high-revenue categories helps businesses understand which product segments contribute most to sales. This information can support inventory planning and category-level marketing decisions.

3.2 Top 10 Frequently Purchased Products

Business Question: What are the 10 most frequently purchased products?

Analysis: Products were grouped and ranked based on the number of order-item records associated with each product.

Result: The top 10 products were identified based on their order-item frequency.

Business Insight: Frequently purchased products indicate strong customer demand. Businesses can use this information to prioritise stock availability and identify popular products.

3.3 Highest Revenue-Generating Product

Business Question: Which product generates the highest revenue?

Analysis: Total revenue was calculated for each product, and the product with the highest revenue was identified.

Result:

- Product: ba82e510acd9a0fe69a44cafea53f9aa	
- Revenue: ₹4.2

Business Insight: The highest revenue-generating product is an important contributor to overall sales. Businesses can focus on maintaining its availability and analysing the factors behind its performance.

3.4 Product Category Revenue Ranking

Business Question: How do product categories rank based on revenue?

Analysis: SQL ranking functions, including RANK(), DENSE_RANK() and ROW_NUMBER(), were used to rank product categories according to their revenue.

Result: pcs occupied the first position in the revenue ranking.

Business Insight: Ranking product categories makes it easier to compare their financial contribution and identify the strongest and weakest categories. This supports better product and marketing decisions.

4. Seller Analysis

4.1 Top 10 Sellers by Revenue

Business Question: Who are the top 10 sellers based on revenue?

Analysis: Seller revenue was calculated by grouping order-item prices by seller and sorting the results in descending order.

Result: The top-performing seller was sao paulo, generating ₹617935.3100000136 in revenue.

Business Insight: Identifying high-revenue sellers helps businesses recognise their major contributors and evaluate seller performance.

4.2 Sellers with the Highest Number of Orders

Business Question: Which sellers have the highest number of orders?

Analysis: Seller order activity was analysed by counting distinct orders associated with each seller.

Result: sao paulo recorded the highest number of orders, with 5076 orders.

Business Insight: Sellers handling a high number of orders demonstrate strong order activity. This information can help businesses monitor seller performance and fulfilment capacity.

4.3 Average Revenue per Seller

Business Question: What is the average revenue generated per seller?

Analysis: Total seller revenue was calculated and compared across sellers to determine the average revenue per seller.

Result: The average revenue per seller was ₹1109.766992481202.

Business Insight: This metric provides an overview of seller-level revenue performance. It helps businesses understand the average financial contribution of sellers.

4.4 Seller On-Time Delivery Performance

Business Question: Which sellers have the highest on-time delivery percentage?

Analysis: Seller delivery performance was evaluated by comparing actual delivery dates with estimated delivery dates and calculating the on-time delivery percentage.

Result: sao paulo recorded the highest on-time delivery percentage of 48.28%.

Business Insight: On-time delivery is an important factor in customer satisfaction. Identifying sellers with strong delivery performance can help businesses understand effective fulfilment practices and monitor delivery reliability.

5. Order and Delivery Analysis

5.1 Late Orders

Business Question: How many orders were delivered later than their estimated delivery dates?

Analysis: Actual delivery dates were compared with estimated delivery dates to identify late deliveries.

Result: 6280 orders were delivered later than their estimated delivery dates.

Business Insight: Late deliveries can affect customer satisfaction and the overall shopping experience. Monitoring late orders helps businesses identify delivery issues and improve logistics.

5.2 Order Cancellation Percentage

Business Question: What percentage of total orders were cancelled?

Analysis: The number of cancelled orders was compared with the total number of orders to calculate the cancellation percentage.

Result: The order cancellation percentage was 0.60%.

Business Insight: A high cancellation percentage may indicate problems in order processing, product availability or customer purchasing decisions. Monitoring cancellations helps businesses identify areas that require improvement.

5.3 Actual Delivery Compared with Estimated Delivery

Business Question: How many days earlier or later were orders delivered compared with their estimated delivery dates?

Analysis: The difference between actual delivery dates and estimated delivery dates was calculated for individual orders.

Result:

- Orders delivered earlier than estimated: 13139
- Orders delivered later than estimated: 1185

Business Insight: Comparing actual and estimated delivery dates helps evaluate delivery reliability. Businesses can use this information to improve delivery estimates and logistics planning.

5.4 Estimated Delivery Time by Customer State

Business Question: Which customer states have the longest estimated delivery times?

Analysis: Estimated delivery duration was calculated and grouped by customer state to compare delivery expectations across regions.

Result: AM recorded the longest average estimated delivery time of 3.61 days.

Business Insight: Regional differences in estimated delivery times can help businesses understand geographical logistics challenges and improve delivery planning.

5.5 Monthly Delivery Performance

Business Question: How does delivery performance vary across months?

Analysis: Monthly delivery performance was evaluated by calculating the difference between actual and estimated delivery dates for each month.

Result: 2016 October recorded the highest average delivery delay.

Business Insight: Monthly delivery analysis helps identify periods with delivery delays and evaluate changes in fulfilment performance over time.

5.6 Orders Exceeding Monthly Average Delivery Delay

Business Question: Which orders took longer than the average delivery delay for their respective months?

Analysis: Individual order delivery differences were compared with the average delivery difference for their respective months.

Result: 21 orders exceeded their respective monthly average delivery delay.

Business Insight: Identifying orders that perform worse than the monthly average helps businesses detect unusual delivery delays and investigate specific fulfilment problems.

6. Customer Review Analysis

6.1 Average Customer Review Score

Business Question: What is the average customer review score?

Analysis: The average review score was calculated using the customer review table.

Result: The average customer review score was 4.0266 out of 5.

Business Insight: The average review score provides an overall indication of customer satisfaction. It helps businesses evaluate how customers perceive their shopping experience.

6.2 Delivery Delays and Review Scores

Business Question: Is there a relationship between delivery delays and customer review scores?

Analysis: Orders and customer reviews were joined to compare average review scores for orders delivered on time and orders delivered late.

Result:

- Average score for on-time deliveries: 4.17
- Average score for late deliveries: 4.48

Business Insight: Comparing review scores across delivery groups helps identify whether late deliveries are associated with lower customer satisfaction. This can help businesses understand the importance of reliable delivery services.

6.3 Low Customer Review Scores

Business Question: How many orders received low review scores below 3?

Analysis: Customer reviews with scores below 3 were identified and counted.

Result: 49 reviews had a score below 3.

Business Insight: Low review scores indicate potentially dissatisfied customers. Analysing these reviews can help businesses identify problems in product quality, delivery or customer service.

6.4 Monthly Five-Star Reviews

Business Question: Which months received the highest number of five-star reviews?

Analysis: Five-star reviews were grouped by month to identify periods with the highest number of positive customer ratings.

Result: May recorded the highest number of five-star reviews, with 8 reviews.

Business Insight: Tracking five-star reviews helps businesses identify periods of positive customer feedback and understand changes in customer satisfaction over time.

Conclusion

This project uses SQL to analyse an e-commerce dataset and extract business insights from customer, sales, product, seller, order, delivery and review data.

SQL queries were used to perform data aggregation, filtering, joins, subqueries, Common Table Expressions (CTEs), and ranking operations.

The analysis demonstrates how SQL can be used to examine business performance, understand customer behaviour, evaluate product and seller performance, and identify delivery and customer satisfaction trends.

The findings can support data-driven business decisions and help identify areas for improvement in e-commerce operations.