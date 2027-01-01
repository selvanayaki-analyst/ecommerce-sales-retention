-- Business question: What share of customers order again within 60 days,
-- by acquisition channel (the channel of their first Delivered order)?
-- Only customers with a full 60 days of follow-up are counted.
USE ecommerce_project;
WITH delivered AS (
    SELECT CustomerID, OrderID, OrderDate, ChannelID
    FROM Fact_Orders
    WHERE OrderStatus = 'Delivered'
),
ranked AS (
    SELECT CustomerID,
           OrderDate,
           ChannelID,
           ROW_NUMBER() OVER (PARTITION BY CustomerID
                              ORDER BY OrderDate, ChannelID, OrderID) AS rn
    FROM delivered
),
first_order AS (
    SELECT CustomerID, OrderDate AS first_date, ChannelID
    FROM ranked
    WHERE rn = 1
),
second_order AS (
    -- next Delivered order on a later day than the first
    SELECT f.CustomerID, MIN(d.OrderDate) AS second_date
    FROM first_order f
    JOIN delivered d
      ON d.CustomerID = f.CustomerID
     AND d.OrderDate > f.first_date
    GROUP BY f.CustomerID
),
eligible AS (
    SELECT CustomerID, first_date, ChannelID
    FROM first_order
    WHERE first_date <= (SELECT DATE_SUB(MAX(OrderDate), INTERVAL 60 DAY)
                         FROM Fact_Orders)
)
SELECT COALESCE(c.ChannelName, 'All channels') AS acquisition_channel,
       COUNT(*) AS eligible_customers,
       SUM(CASE WHEN DATEDIFF(s.second_date, e.first_date) <= 60
                THEN 1 ELSE 0 END) AS returned_customers,
       ROUND(100 * SUM(CASE WHEN DATEDIFF(s.second_date, e.first_date) <= 60
                            THEN 1 ELSE 0 END) / COUNT(*), 2) AS repeat_rate_pct
FROM eligible e
JOIN Dim_Channel c ON c.ChannelID = e.ChannelID
LEFT JOIN second_order s ON s.CustomerID = e.CustomerID
GROUP BY c.ChannelName WITH ROLLUP;
