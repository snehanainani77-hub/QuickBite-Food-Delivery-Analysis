-- 1. Overall cancellation rate
SELECT
    COUNT(*) AS total_orders,
    SUM(status = 'Cancelled') AS cancelled_orders,
    ROUND(
        SUM(status = 'Cancelled') * 100.0 / COUNT(*),
        2
    ) AS cancellation_rate_pct
FROM orders;

-- 2. Average delivery time for valid delivered orders
SELECT
    ROUND(AVG(delivery_minutes), 2) AS avg_delivery_minutes
FROM orders
WHERE status = 'Delivered'
  AND delivery_minutes IS NOT NULL;
  
  -- 3. Overall late delivery rate
SELECT
    COUNT(is_late) AS measurable_deliveries,
    SUM(is_late = 1) AS late_deliveries,
    ROUND(
        SUM(is_late = 1) * 100.0 / COUNT(is_late),
        2
    ) AS late_rate_pct
FROM orders
WHERE status = 'Delivered';

-- 4. Cancellation rate by restaurant city
SELECT
    r.city AS restaurant_city,
    COUNT(*) AS total_orders,
    SUM(o.status = 'Cancelled') AS cancelled_orders,
    ROUND(
        SUM(o.status = 'Cancelled') * 100.0 / COUNT(*),
        2
    ) AS cancellation_rate_pct
FROM orders o
LEFT JOIN restaurants r
    ON o.restaurant_id = r.restaurant_id
GROUP BY r.city
ORDER BY cancellation_rate_pct DESC;

-- 5. Cancellation rate by city and cancellation reason
SELECT
    r.city AS restaurant_city,
    o.cancel_reason,
    COUNT(*) AS cancelled_orders
FROM orders o
LEFT JOIN restaurants r
    ON o.restaurant_id = r.restaurant_id
WHERE o.status = 'Cancelled'
GROUP BY r.city, o.cancel_reason
ORDER BY r.city, cancelled_orders DESC;

-- 6. Late delivery rate by restaurant city and order hour
SELECT
    r.city AS restaurant_city,
    o.order_hour,
    COUNT(o.is_late) AS measurable_deliveries,
    SUM(o.is_late = 1) AS late_deliveries,
    ROUND(
        SUM(o.is_late = 1) * 100.0 / COUNT(o.is_late),
        2
    ) AS late_rate_pct
FROM orders o
LEFT JOIN restaurants r
    ON o.restaurant_id = r.restaurant_id
WHERE o.status = 'Delivered'
GROUP BY r.city, o.order_hour
ORDER BY r.city, o.order_hour;

-- 7. Late delivery rate by rider vehicle type
SELECT
    r.vehicle_type,
    COUNT(o.is_late) AS measurable_deliveries,
    SUM(o.is_late = 1) AS late_deliveries,
    ROUND(
        SUM(o.is_late = 1) * 100.0 / COUNT(o.is_late),
        2
    ) AS late_rate_pct
FROM orders o
LEFT JOIN riders r
    ON o.rider_id = r.rider_id
WHERE o.status = 'Delivered'
GROUP BY r.vehicle_type
ORDER BY late_rate_pct DESC;


-- 8. Repeat-customer rate by first delivered order timing
WITH ranked_orders AS (
    SELECT
        customer_id,
        order_id,
        order_time,
        is_late,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY order_time, order_id
        ) AS order_rank
    FROM orders
    WHERE status = 'Delivered'
),
first_orders AS (
    SELECT
        customer_id,
        order_id,
        order_time,
        is_late
    FROM ranked_orders
    WHERE order_rank = 1
      AND is_late IS NOT NULL
)
SELECT
    CASE
        WHEN f.is_late = 0 THEN 'On-time first order'
        WHEN f.is_late = 1 THEN 'Late first order'
    END AS first_order_type,
    COUNT(*) AS customers,
    SUM(
        EXISTS (
            SELECT 1
            FROM orders o
            WHERE o.customer_id = f.customer_id
              AND o.status = 'Delivered'
              AND o.order_time > f.order_time
        )
    ) AS repeat_customers,
    ROUND(
        SUM(
            EXISTS (
                SELECT 1
                FROM orders o
                WHERE o.customer_id = f.customer_id
                  AND o.status = 'Delivered'
                  AND o.order_time > f.order_time
            )
        ) * 100.0 / COUNT(*),
        2
    ) AS repeat_rate_pct
FROM first_orders f
GROUP BY f.is_late
ORDER BY f.is_late;

-- 9. Repeat customers by coupon usage

WITH first_orders AS (
    SELECT
        customer_id,
        order_time,
        coupon_code,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY order_time, order_id
        ) AS rn
    FROM orders
    WHERE status = 'Delivered'
),
repeat_status AS (
    SELECT
        f.customer_id,
        f.coupon_code,
        MAX(CASE WHEN o.order_id IS NOT NULL THEN 1 ELSE 0 END) AS repeat_order
    FROM first_orders f
    LEFT JOIN orders o
        ON f.customer_id = o.customer_id
        AND o.status = 'Delivered'
        AND o.order_time > f.order_time
    WHERE f.rn = 1
      AND (f.coupon_code = 'QUICK50'
           OR f.coupon_code IS NULL
           OR f.coupon_code = '')
    GROUP BY f.customer_id, f.coupon_code
)
SELECT
    CASE
        WHEN coupon_code = 'QUICK50' THEN 'QUICK50'
        ELSE 'No coupon'
    END AS coupon_group,
    COUNT(*) AS customers,
    SUM(repeat_order) AS repeat_customers,
    ROUND(AVG(repeat_order) * 100, 2) AS repeat_rate_pct
FROM repeat_status
GROUP BY coupon_group;

-- 10. Joining
SELECT
    o.*,
    r.city AS restaurant_city,
    rd.vehicle_type
FROM orders o
LEFT JOIN restaurants r
    ON o.restaurant_id = r.restaurant_id
LEFT JOIN riders rd
    ON o.rider_id = rd.rider_id;
    
-- 11. Restaurant performance analysis

SELECT
    r.restaurant_name,
    r.city,
    COUNT(o.order_id) AS total_orders,
    SUM(o.status = 'Delivered') AS delivered_orders,
    ROUND(AVG(o.rating), 2) AS avg_rating
FROM restaurants r
LEFT JOIN orders o
    ON r.restaurant_id = o.restaurant_id
GROUP BY
    r.restaurant_id,
    r.restaurant_name,
    r.city
ORDER BY total_orders DESC;

-- 12. Validate that LEFT JOINs do not change the total order count

SELECT
    (SELECT COUNT(*) FROM orders) AS original_orders,
    COUNT(*) AS joined_orders
FROM orders o
LEFT JOIN restaurants r
    ON o.restaurant_id = r.restaurant_id
LEFT JOIN riders rd
    ON o.rider_id = rd.rider_id;