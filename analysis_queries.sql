-- E-commerce Operations KPI & WBR Analysis
-- Dialect: MySQL 8+
-- Dataset: orders.csv, support_tickets.csv (synthetic, generated for this case study)

-- 1. Weekly Business Review (WBR) metrics
SELECT
    DATE_SUB(order_date, INTERVAL WEEKDAY(order_date) DAY) AS week_start,
    COUNT(*) AS total_orders,
    SUM(order_status = 'Delivered') AS delivered_orders,
    SUM(order_status = 'Cancelled') AS cancelled_orders,
    ROUND(100.0 * SUM(order_status = 'Cancelled') / COUNT(*), 2) AS cancellation_rate_pct,
    SUM(order_status = 'Delivered'
        AND actual_delivery_days > promised_delivery_days) AS late_deliveries,
    ROUND(100.0 * SUM(order_status = 'Delivered'
        AND actual_delivery_days > promised_delivery_days)
        / NULLIF(SUM(order_status = 'Delivered'), 0), 2) AS late_delivery_rate_pct,
    ROUND(AVG(order_value), 2) AS average_order_value
FROM orders
GROUP BY week_start
ORDER BY week_start;

-- 2. Regional operational performance
SELECT
    region,
    COUNT(*) AS total_orders,
    SUM(order_status = 'Cancelled') AS cancelled_orders,
    ROUND(100.0 * SUM(order_status = 'Cancelled') / COUNT(*), 2) AS cancellation_rate_pct,
    SUM(order_status = 'Delivered'
        AND actual_delivery_days > promised_delivery_days) AS late_deliveries,
    ROUND(100.0 * SUM(order_status = 'Delivered'
        AND actual_delivery_days > promised_delivery_days)
        / NULLIF(SUM(order_status = 'Delivered'), 0), 2) AS late_delivery_rate_pct
FROM orders
GROUP BY region
ORDER BY late_delivery_rate_pct DESC;

-- 3. Sales channel and category breakdown
SELECT
    sales_channel,
    category,
    COUNT(*) AS orders,
    ROUND(SUM(order_value), 2) AS gross_order_value,
    ROUND(AVG(order_value), 2) AS average_order_value,
    ROUND(100.0 * SUM(order_status = 'Cancelled') / COUNT(*), 2) AS cancellation_rate_pct
FROM orders
GROUP BY sales_channel, category
ORDER BY gross_order_value DESC;

-- 4. Support workload and resolution performance
SELECT
    issue_type,
    COUNT(*) AS ticket_count,
    SUM(ticket_status = 'Resolved') AS resolved_tickets,
    ROUND(AVG(CASE WHEN ticket_status = 'Resolved' THEN resolution_hours END), 2)
        AS avg_resolution_hours
FROM support_tickets
GROUP BY issue_type
ORDER BY ticket_count DESC;

-- 5. Join orders to tickets: late/cancelled order support incidence
SELECT
    o.order_status,
    CASE
        WHEN o.order_status = 'Delivered'
             AND o.actual_delivery_days > o.promised_delivery_days THEN 'Late'
        WHEN o.order_status = 'Delivered' THEN 'On-time'
        ELSE 'Cancelled'
    END AS fulfilment_group,
    COUNT(DISTINCT o.order_id) AS orders,
    COUNT(DISTINCT s.ticket_id) AS support_tickets
FROM orders o
LEFT JOIN support_tickets s ON o.order_id = s.order_id
GROUP BY o.order_status, fulfilment_group
ORDER BY orders DESC;

-- 6. Delivery-time distribution (delivered orders only)
SELECT actual_delivery_days, COUNT(*) AS delivered_orders,
       SUM(actual_delivery_days > promised_delivery_days) AS late_orders
FROM orders WHERE order_status = 'Delivered'
GROUP BY actual_delivery_days ORDER BY actual_delivery_days;

-- 7. Late-delivery performance by product category
SELECT category, COUNT(*) AS delivered_orders,
       SUM(actual_delivery_days > promised_delivery_days) AS late_deliveries,
       ROUND(100.0 * SUM(actual_delivery_days > promised_delivery_days) / COUNT(*), 2) AS late_rate_pct
FROM orders WHERE order_status = 'Delivered'
GROUP BY category ORDER BY late_rate_pct DESC;

-- 8. Late-delivery performance by sales channel
SELECT sales_channel, COUNT(*) AS delivered_orders,
       SUM(actual_delivery_days > promised_delivery_days) AS late_deliveries,
       ROUND(100.0 * SUM(actual_delivery_days > promised_delivery_days) / COUNT(*), 2) AS late_rate_pct
FROM orders WHERE order_status = 'Delivered'
GROUP BY sales_channel ORDER BY late_rate_pct DESC;

-- 9. Cancellation performance by sales channel
SELECT sales_channel, COUNT(*) AS total_orders,
       SUM(order_status = 'Cancelled') AS cancelled_orders,
       ROUND(100.0 * SUM(order_status = 'Cancelled') / COUNT(*), 2) AS cancellation_rate_pct
FROM orders GROUP BY sales_channel ORDER BY cancellation_rate_pct DESC;

-- 10. Cancellation performance by customer type
SELECT customer_type, COUNT(*) AS total_orders,
       SUM(order_status = 'Cancelled') AS cancelled_orders,
       ROUND(100.0 * SUM(order_status = 'Cancelled') / COUNT(*), 2) AS cancellation_rate_pct
FROM orders GROUP BY customer_type ORDER BY cancellation_rate_pct DESC;

-- 11. Revenue and order contribution by region
SELECT region, COUNT(*) AS orders, ROUND(SUM(order_value), 2) AS gross_order_value,
       ROUND(100.0 * SUM(order_value) / (SELECT SUM(order_value) FROM orders), 2) AS revenue_share_pct
FROM orders GROUP BY region ORDER BY gross_order_value DESC;

-- 12. High-value late deliveries (top 10)
SELECT order_id, order_date, region, sales_channel, category, order_value,
       promised_delivery_days, actual_delivery_days,
       actual_delivery_days - promised_delivery_days AS delay_days
FROM orders
WHERE order_status = 'Delivered' AND actual_delivery_days > promised_delivery_days
ORDER BY order_value DESC LIMIT 10;

-- 13. Open support backlog by issue type
SELECT issue_type, COUNT(*) AS open_tickets,
       ROUND(AVG(DATEDIFF(CURDATE(), created_date)), 1) AS avg_ticket_age_days
FROM support_tickets WHERE ticket_status <> 'Resolved'
GROUP BY issue_type ORDER BY open_tickets DESC;

-- 14. Ticket resolution rate and average resolution time by issue type
SELECT issue_type, COUNT(*) AS total_tickets,
       SUM(ticket_status = 'Resolved') AS resolved_tickets,
       ROUND(100.0 * SUM(ticket_status = 'Resolved') / COUNT(*), 2) AS resolution_rate_pct,
       ROUND(AVG(CASE WHEN ticket_status = 'Resolved' THEN resolution_hours END), 2) AS avg_resolution_hours
FROM support_tickets GROUP BY issue_type ORDER BY total_tickets DESC;

-- 15. Orders generating multiple support tickets
SELECT o.order_id, o.order_status, o.region, o.order_value,
       COUNT(s.ticket_id) AS ticket_count
FROM orders o JOIN support_tickets s ON s.order_id = o.order_id
GROUP BY o.order_id, o.order_status, o.region, o.order_value
HAVING COUNT(s.ticket_id) > 1 ORDER BY ticket_count DESC, o.order_id;

-- 16. Ticket incidence by region and fulfilment group
SELECT o.region,
       CASE WHEN o.order_status = 'Cancelled' THEN 'Cancelled'
            WHEN o.actual_delivery_days > o.promised_delivery_days THEN 'Late'
            ELSE 'On-time' END AS fulfilment_group,
       COUNT(DISTINCT o.order_id) AS orders,
       COUNT(DISTINCT s.ticket_id) AS tickets,
       ROUND(100.0 * COUNT(DISTINCT s.ticket_id) / COUNT(DISTINCT o.order_id), 2) AS tickets_per_100_orders
FROM orders o LEFT JOIN support_tickets s ON s.order_id = o.order_id
GROUP BY o.region, fulfilment_group ORDER BY o.region, tickets_per_100_orders DESC;

-- 17. Week-over-week order and cancellation trend
WITH weekly AS (
    SELECT DATE_SUB(order_date, INTERVAL WEEKDAY(order_date) DAY) AS week_start,
           COUNT(*) AS total_orders, SUM(order_status = 'Cancelled') AS cancelled_orders
    FROM orders GROUP BY week_start
), trend AS (
    SELECT weekly.*, LAG(total_orders) OVER (ORDER BY week_start) AS prior_week_orders,
           LAG(cancelled_orders) OVER (ORDER BY week_start) AS prior_week_cancellations
    FROM weekly
)
SELECT week_start, total_orders, prior_week_orders,
       ROUND(100.0 * (total_orders - prior_week_orders) / NULLIF(prior_week_orders, 0), 2) AS orders_wow_change_pct,
       cancelled_orders, prior_week_cancellations
FROM trend ORDER BY week_start;

-- 18. Week-over-week late-delivery rate trend
WITH weekly AS (
    SELECT DATE_SUB(order_date, INTERVAL WEEKDAY(order_date) DAY) AS week_start,
           SUM(order_status = 'Delivered') AS delivered_orders,
           SUM(order_status = 'Delivered' AND actual_delivery_days > promised_delivery_days) AS late_deliveries
    FROM orders GROUP BY week_start
), rates AS (
    SELECT week_start, delivered_orders, late_deliveries,
           ROUND(100.0 * late_deliveries / NULLIF(delivered_orders, 0), 2) AS late_rate_pct
    FROM weekly
)
SELECT rates.*, LAG(late_rate_pct) OVER (ORDER BY week_start) AS prior_week_late_rate_pct,
       ROUND(late_rate_pct - LAG(late_rate_pct) OVER (ORDER BY week_start), 2) AS wow_change_percentage_points
FROM rates ORDER BY week_start;

-- 19. Category-region operational comparison
SELECT region, category, COUNT(*) AS total_orders,
       SUM(order_status = 'Cancelled') AS cancelled_orders,
       ROUND(100.0 * SUM(order_status = 'Cancelled') / COUNT(*), 2) AS cancellation_rate_pct,
       SUM(order_status = 'Delivered' AND actual_delivery_days > promised_delivery_days) AS late_deliveries,
       ROUND(100.0 * SUM(order_status = 'Delivered' AND actual_delivery_days > promised_delivery_days)
             / NULLIF(SUM(order_status = 'Delivered'), 0), 2) AS late_rate_pct
FROM orders GROUP BY region, category
ORDER BY late_rate_pct DESC, total_orders DESC;

-- 20. Support issue mix by fulfilment group
SELECT CASE WHEN o.order_status = 'Cancelled' THEN 'Cancelled'
            WHEN o.actual_delivery_days > o.promised_delivery_days THEN 'Late'
            ELSE 'On-time' END AS fulfilment_group,
       s.issue_type, COUNT(*) AS ticket_count,
       ROUND(AVG(CASE WHEN s.ticket_status = 'Resolved' THEN s.resolution_hours END), 2) AS avg_resolution_hours
FROM support_tickets s JOIN orders o ON o.order_id = s.order_id
GROUP BY fulfilment_group, s.issue_type
ORDER BY fulfilment_group, ticket_count DESC;
