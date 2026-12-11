-- Monthly revenue per customer with a running total.
WITH monthly AS (
    SELECT
        c.id AS customer_id,
        c.name,
        date_trunc('month', o.created_at) AS month,
        SUM(o.total_cents) / 100.0 AS revenue
    FROM customers c
    JOIN orders o ON o.customer_id = c.id
    WHERE o.status = 'paid'
      AND o.created_at >= DATE '2025-01-01'
    GROUP BY c.id, c.name, date_trunc('month', o.created_at)
)
SELECT
    customer_id,
    name,
    month,
    revenue,
    SUM(revenue) OVER (PARTITION BY customer_id ORDER BY month) AS running_total
FROM monthly
WHERE revenue > 100
ORDER BY customer_id, month
LIMIT 50;
