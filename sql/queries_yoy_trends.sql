-- DV Tech - Year-over-Year (YOY) Trends
-- Compare current year vs previous year performance

-- YOY revenue by month
SELECT 
    DATE_FORMAT(sale_date, '%m') AS month_num,
    DATE_FORMAT(sale_date, '%b') AS month_name,
    SUM(CASE WHEN YEAR(sale_date) = YEAR(CURDATE()) THEN quantity * unit_price ELSE 0 END) AS current_year_revenue,
    SUM(CASE WHEN YEAR(sale_date) = YEAR(CURDATE()) - 1 THEN quantity * unit_price ELSE 0 END) AS prior_year_revenue
FROM sales
WHERE sale_date >= DATE_SUB(CURDATE(), INTERVAL 24 MONTH)
GROUP BY DATE_FORMAT(sale_date, '%m'), DATE_FORMAT(sale_date, '%b')
ORDER BY month_num;

-- YOY growth percentage
WITH yearly_totals AS (
    SELECT 
        YEAR(sale_date) AS year,
        SUM(quantity * unit_price) AS total_revenue
    FROM sales
    GROUP BY YEAR(sale_date)
)
SELECT 
    year,
    total_revenue,
    LAG(total_revenue) OVER (ORDER BY year) AS prior_year_revenue,
    ROUND(((total_revenue - LAG(total_revenue) OVER (ORDER BY year)) / LAG(total_revenue) OVER (ORDER BY year)) * 100, 2) AS yoy_growth_pct
FROM yearly_totals
ORDER BY year;
