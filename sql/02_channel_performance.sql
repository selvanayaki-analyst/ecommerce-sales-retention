-- Business question: How does each order channel perform by year?
-- Delivered orders only.
USE ecommerce_project;
SELECT c.ChannelName,
       YEAR(o.OrderDate) AS order_year,
       COUNT(DISTINCT o.OrderID) AS orders,
       ROUND(SUM(o.Quantity * p.UnitPrice * (1 - o.DiscountPct / 100)), 0) AS net_revenue,
       ROUND(SUM(o.Quantity * p.UnitPrice * (1 - o.DiscountPct / 100))
             / COUNT(DISTINCT o.OrderID), 2) AS avg_order_value
FROM Fact_Orders o
JOIN Dim_Product p ON p.ProductID = o.ProductID
JOIN Dim_Channel c ON c.ChannelID = o.ChannelID
WHERE o.OrderStatus = 'Delivered'
GROUP BY c.ChannelName, YEAR(o.OrderDate)
ORDER BY c.ChannelName, order_year;
