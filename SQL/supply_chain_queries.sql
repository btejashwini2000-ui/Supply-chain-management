
use supply_chain_management;
select database();
show tables;


## Part 1: Look at the data ##
# 1. show 10 orders 
SELECT * FROM fact_orders LIMIT 10;

# 2. Show only some columns
SELECT Order_ID, Order_Date, Ship_Mode, Carrier, Revenue
FROM fact_orders
LIMIT 10;

## Part 2: Filter (WHERE) ##
# 3. Orders that arrived late
SELECT COUNT(*) AS late_orders
FROM fact_orders
WHERE Delay_Days > 0;

# 4. Air orders worth more than 100,000
SELECT Order_ID, Revenue
FROM fact_orders
WHERE Ship_Mode = 'Air' AND Revenue > 100000;

## Part 3: Sort (ORDER BY) ##
# 5. The 5 biggest orders
SELECT Order_ID, Ship_Mode, Revenue
FROM fact_orders
ORDER BY Revenue DESC
LIMIT 5;

## Part 4: Count and add up (COUNT, SUM, AVG) ##
# 6. The main numbers
SELECT COUNT(*) AS total_orders,
       ROUND(SUM(Revenue), 0) AS total_revenue,
       ROUND(SUM(Revenue) - SUM(COGS), 0) AS gross_profit,
       ROUND((SUM(Revenue) - SUM(COGS)) / SUM(Revenue) * 100, 1) AS margin_pct
FROM fact_orders;

# 7. Average delay of the late orders
SELECT ROUND(AVG(Delay_Days), 2) AS avg_delay_days
FROM fact_orders
WHERE Delay_Days > 0;

## Part 5: Group (GROUP BY) ##
# 8. Orders and revenue by ship mode
SELECT Ship_Mode,
       COUNT(*) AS orders,
       ROUND(SUM(Revenue), 0) AS revenue
FROM fact_orders
GROUP BY Ship_Mode
ORDER BY revenue DESC;

# 9. On-time % by ship mode
SELECT Ship_Mode,
       COUNT(*) AS orders,
       ROUND(AVG(Delivery_Status = 'On-Time') * 100, 1) AS on_time_pct
FROM fact_orders
GROUP BY Ship_Mode
ORDER BY on_time_pct;

# 10. Orders per year
SELECT YEAR(Order_Date) AS yr, COUNT(*) AS orders, ROUND(SUM(Revenue), 0) AS revenue
FROM fact_orders
GROUP BY YEAR(Order_Date)
ORDER BY yr;

## Part 6: Joins ##
# 11. Revenue by customer region
SELECT c.Customer_Region,
       COUNT(*) AS orders,
       ROUND(SUM(o.Revenue), 0) AS revenue
FROM fact_orders o
JOIN dim_customer c ON o.Customer_ID = c.Customer_ID
GROUP BY c.Customer_Region
ORDER BY revenue DESC;

# 12. Revenue by customer segment
SELECT c.Customer_Segment,
       ROUND(SUM(o.Revenue), 0) AS revenue
FROM fact_orders o
JOIN dim_customer c ON o.Customer_ID = c.Customer_ID
GROUP BY c.Customer_Segment
ORDER BY revenue DESC;

# 13. Top 10 products by revenue
SELECT p.Product_Name,
       ROUND(SUM(o.Revenue), 0) AS revenue
FROM fact_orders o
JOIN dim_product p ON o.Product_ID = p.Product_ID
GROUP BY p.Product_Name
ORDER BY revenue DESC
LIMIT 10;

# 14. Profit margin % by category
SELECT p.Category,
       ROUND((SUM(o.Revenue) - SUM(o.COGS)) / SUM(o.Revenue) * 100, 1) AS margin_pct
FROM fact_orders o
JOIN dim_product p ON o.Product_ID = p.Product_ID
GROUP BY p.Category
ORDER BY margin_pct DESC;

# 15. On-time % by supplier tier
SELECT s.Supplier_Tier,
       COUNT(*) AS orders,
       ROUND(AVG(o.Delivery_Status = 'On-Time') * 100, 1) AS on_time_pct
FROM fact_orders o
JOIN dim_supplier s ON o.Supplier_ID = s.Supplier_ID
GROUP BY s.Supplier_Tier
ORDER BY s.Supplier_Tier;

# 16. Customers who never ordered
SELECT COUNT(*) AS never_ordered
FROM dim_customer c
LEFT JOIN fact_orders o ON c.Customer_ID = o.Customer_ID
WHERE o.Order_ID IS NULL;

# 17. Label every order by lateness
SELECT CASE
         WHEN Delay_Days = 0 THEN '1 On time'
         WHEN Delay_Days BETWEEN 1 AND 3 THEN '2 Slightly late'
         ELSE '3 Very late'
       END AS delivery_label,
       COUNT(*) AS orders
FROM fact_orders
GROUP BY delivery_label
ORDER BY delivery_label;

# 18. How late are the late orders (buckets)
SELECT CASE
         WHEN Delay_Days = 1 THEN '1 day'
         WHEN Delay_Days BETWEEN 2 AND 3 THEN '2-3 days'
         WHEN Delay_Days BETWEEN 4 AND 6 THEN '4-6 days'
         WHEN Delay_Days BETWEEN 7 AND 10 THEN '7-10 days'
         WHEN Delay_Days BETWEEN 11 AND 20 THEN '11-20 days'
         ELSE '21+ days'
       END AS delay_bucket,
       COUNT(*) AS late_orders
FROM fact_orders
WHERE Delay_Days > 0
GROUP BY delay_bucket
ORDER BY MIN(Delay_Days);

# 19. Perfect orders (on time and fully shipped)
SELECT SUM(CASE WHEN Delivery_Status = 'On-Time' AND Fill_Rate_Pct = 100 THEN 1 ELSE 0 END) AS perfect_orders,
       ROUND(AVG(Delivery_Status = 'On-Time' AND Fill_Rate_Pct = 100) * 100, 1) AS perfect_pct
FROM fact_orders;

## Part 8: Dates ##
# 20. Revenue each month
SELECT DATE_FORMAT(Order_Date, '%Y-%m') AS ym,
       COUNT(*) AS orders,
       ROUND(SUM(Revenue), 0) AS revenue
FROM fact_orders
GROUP BY ym
ORDER BY ym;

# 21. Average days from order to delivery
SELECT ROUND(AVG(DATEDIFF(Actual_Delivery_Date, Order_Date)), 1) AS avg_cycle_days
FROM fact_orders;

# 22. Orders bigger than the average order
SELECT COUNT(*) AS above_average_orders
FROM fact_orders
WHERE Revenue > (SELECT AVG(Revenue) FROM fact_orders);

# 23. Customers who spend more than the average customer
SELECT COUNT(*) AS above_average_customers
FROM (SELECT Customer_ID, SUM(Revenue) AS total
      FROM fact_orders
      GROUP BY Customer_ID) t
WHERE total > (SELECT AVG(total)
               FROM (SELECT SUM(Revenue) AS total
                     FROM fact_orders
                     GROUP BY Customer_ID) x);
                     
  # 24. Monthly revenue and growth vs the previous month
  WITH monthly AS (
  SELECT DATE_FORMAT(Order_Date, '%Y-%m') AS ym,
         SUM(Revenue) AS rev
  FROM fact_orders
  GROUP BY ym
)
SELECT ym,
       ROUND(rev, 0) AS revenue,
       ROUND((rev - LAG(rev) OVER (ORDER BY ym)) / LAG(rev) OVER (ORDER BY ym) * 100, 1) AS growth_pct
FROM monthly
ORDER BY ym;

# 25. Running total of revenue
WITH monthly AS (
  SELECT DATE_FORMAT(Order_Date, '%Y-%m') AS ym,
         SUM(Revenue) AS rev
  FROM fact_orders
  GROUP BY ym
)
SELECT ym,
       ROUND(rev, 0) AS revenue,
       ROUND(SUM(rev) OVER (ORDER BY ym), 0) AS running_total
FROM monthly
ORDER BY ym;

# 26. Top 5 suppliers by on-time %
SELECT s.Supplier_Name,
       s.Supplier_Tier,
       COUNT(*) AS orders,
       ROUND(AVG(o.Delivery_Status = 'On-Time') * 100, 1) AS on_time_pct,
       RANK() OVER (ORDER BY AVG(o.Delivery_Status = 'On-Time') DESC) AS rnk
FROM fact_orders o
JOIN dim_supplier s ON o.Supplier_ID = s.Supplier_ID
GROUP BY s.Supplier_ID, s.Supplier_Name, s.Supplier_Tier
ORDER BY rnk
LIMIT 5;

# 27. Bottom 5 suppliers
SELECT s.Supplier_Name,
       s.Supplier_Tier,
       COUNT(*) AS orders,
       ROUND(AVG(o.Delivery_Status = 'On-Time') * 100, 1) AS on_time_pct
FROM fact_orders o
JOIN dim_supplier s ON o.Supplier_ID = s.Supplier_ID
GROUP BY s.Supplier_ID, s.Supplier_Name, s.Supplier_Tier
ORDER BY on_time_pct
LIMIT 5;

# 28. The best supplier inside each tier
WITH t AS (
  SELECT s.Supplier_Tier, s.Supplier_Name,
         COUNT(*) AS orders,
         ROUND(AVG(o.Delivery_Status = 'On-Time') * 100, 1) AS on_time_pct
  FROM fact_orders o
  JOIN dim_supplier s ON o.Supplier_ID = s.Supplier_ID
  GROUP BY s.Supplier_ID, s.Supplier_Tier, s.Supplier_Name
)
SELECT *
FROM (SELECT t.*,
             RANK() OVER (PARTITION BY Supplier_Tier ORDER BY on_time_pct DESC) AS rnk
      FROM t) r
WHERE rnk = 1;

# 29. On-time % by processing time
SELECT CASE
         WHEN Processing_Days <= 2 THEN '1-2 days'
         WHEN Processing_Days <= 4 THEN '3-4 days'
         WHEN Processing_Days <= 6 THEN '5-6 days'
         WHEN Processing_Days <= 8 THEN '7-8 days'
         ELSE '9+ days'
       END AS processing_bucket,
       COUNT(*) AS orders,
       ROUND(AVG(Delivery_Status = 'On-Time') * 100, 1) AS on_time_pct
FROM fact_orders
GROUP BY processing_bucket
ORDER BY MIN(Processing_Days);

# 30. Promised lead time vs actual processing and transit by ship mode
SELECT Ship_Mode,
       ROUND(AVG(DATEDIFF(Promised_Delivery_Date, Order_Date)), 1) AS promised_days,
       ROUND(AVG(Processing_Days), 1) AS avg_processing_days,
       ROUND(AVG(Transit_Days), 1) AS avg_transit_days,
       ROUND(AVG(Delivery_Status = 'On-Time') * 100, 1) AS on_time_pct
FROM fact_orders
GROUP BY Ship_Mode
ORDER BY promised_days;
                     
					