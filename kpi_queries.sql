-- 1. إجمالي الإيرادات المكتملة ومتوسط قيمة الطلب (AOV)
SELECT
    COUNT(*) AS completed_orders,
    SUM(revenue) AS total_completed_revenue,
    ROUND(AVG(revenue), 2) AS avg_order_value
FROM sales
WHERE status = 'Completed';

-- 2. معدل الإلغاء والإرجاع (Cancellation & Return Rate)
SELECT
    COUNT(*) AS total_orders,
    SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders,
    SUM(CASE WHEN status = 'Returned' THEN 1 ELSE 0 END) AS returned_orders,
    ROUND(
        100.0 * SUM(CASE WHEN status IN ('Cancelled', 'Returned') THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS failure_rate_pct
FROM sales;

-- 3. الإيرادات حسب الفئة مع ترتيبها (Window Function)
SELECT
    category,
    SUM(revenue) AS category_revenue,
    RANK() OVER (ORDER BY SUM(revenue) DESC) AS revenue_rank
FROM sales
WHERE status = 'Completed'
GROUP BY category;

-- 4. الإيرادات الشهرية ونسبة النمو مقارنة بالشهر السابق (MoM Growth)
WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', order_date) AS month_start,
        SUM(revenue) AS monthly_revenue
    FROM sales
    WHERE status = 'Completed'
    GROUP BY DATE_TRUNC('month', order_date)
)
SELECT
    month_start,
    monthly_revenue,
    LAG(monthly_revenue) OVER (ORDER BY month_start) AS prev_month_revenue,
    ROUND(
        100.0 * (monthly_revenue - LAG(monthly_revenue) OVER (ORDER BY month_start))
        / NULLIF(LAG(monthly_revenue) OVER (ORDER BY month_start), 0),
        2
    ) AS mom_growth_pct
FROM monthly_sales
ORDER BY month_start;

-- 5. أكثر العملاء إنفاقاً (Top Customers)
SELECT
    customer_id,
    COUNT(*) AS orders_count,
    SUM(revenue) AS total_spent
FROM sales
WHERE status = 'Completed'
GROUP BY customer_id
ORDER BY total_spent DESC;