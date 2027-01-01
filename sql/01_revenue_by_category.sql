-- Business question: How did net revenue change by category, 2024 vs 2025?
-- Delivered orders only.
-- Net revenue = Quantity * UnitPrice * (1 - DiscountPct / 100)

USE ecommerce_project;
WITH sales AS (
    SELECT p.Category,
           YEAR(o.OrderDate) AS order_year,
           o.Quantity * p.UnitPrice * (1 - o.DiscountPct / 100) AS net_revenue
    FROM Fact_Orders o
    JOIN Dim_Product p ON p.ProductID = o.ProductID
    WHERE o.OrderStatus = 'Delivered'
),
by_category AS (
    SELECT COALESCE(Category, 'All categories') AS category,
           SUM(CASE WHEN order_year = 2024 THEN net_revenue ELSE 0 END) AS revenue_2024,
           SUM(CASE WHEN order_year = 2025 THEN net_revenue ELSE 0 END) AS revenue_2025
    FROM sales
    GROUP BY Category WITH ROLLUP
)
SELECT category,
       ROUND(revenue_2024, 0) AS revenue_2024,
       ROUND(revenue_2025, 0) AS revenue_2025,
       ROUND(revenue_2025 - revenue_2024, 0) AS revenue_change,
       ROUND((revenue_2025 - revenue_2024) * 100 / NULLIF(revenue_2024, 0), 2) AS yoy_pct
FROM by_category;
