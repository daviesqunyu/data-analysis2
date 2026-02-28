-- DV Tech - Region-wise Sales Performance (Kenya)
-- For dashboard: sales by region

-- Revenue by region (current year)
SELECT 
    r.region_name,
    SUM(s.quantity * s.unit_price) AS revenue,
    SUM(s.quantity) AS units_sold
FROM sales s
JOIN regions r ON s.region_id = r.region_id
WHERE YEAR(s.sale_date) = YEAR(CURDATE())
GROUP BY r.region_id, r.region_name
ORDER BY revenue DESC;

-- Region share of total revenue (%)
WITH region_revenue AS (
    SELECT 
        r.region_name,
        SUM(s.quantity * s.unit_price) AS revenue
    FROM sales s
    JOIN regions r ON s.region_id = r.region_id
    WHERE s.sale_date >= DATE_SUB(CURDATE(), INTERVAL 12 MONTH)
    GROUP BY r.region_id, r.region_name
),
total AS (SELECT SUM(revenue) AS total FROM region_revenue)
SELECT 
    rr.region_name,
    rr.revenue,
    ROUND((rr.revenue / t.total) * 100, 1) AS share_pct
FROM region_revenue rr, total t
ORDER BY rr.revenue DESC;
