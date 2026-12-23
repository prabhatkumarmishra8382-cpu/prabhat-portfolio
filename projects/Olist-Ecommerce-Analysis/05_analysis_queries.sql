/* Olist analytics — PostgreSQL
   Revenue = delivered order item price; excludes freight.
   Person-level customer key = customer_unique_id.
*/

/* 1. Top product IDs by delivered merchandise revenue */
WITH product_revenue AS (
    SELECT oi.product_id,
           COALESCE(t.product_category_name_english,p.product_category_name,'Unknown') AS category,
           SUM(oi.price)::numeric(14,2) AS revenue,
           COUNT(DISTINCT oi.order_id) AS orders
    FROM olist_order_items oi
    JOIN olist_orders o ON o.order_id=oi.order_id
    LEFT JOIN olist_products p ON p.product_id=oi.product_id
    LEFT JOIN product_category_name_translation t ON t.product_category_name=p.product_category_name
    WHERE o.order_status='delivered'
    GROUP BY oi.product_id, COALESCE(t.product_category_name_english,p.product_category_name,'Unknown')
), ranked AS (
    SELECT RANK() OVER(ORDER BY revenue DESC) AS revenue_rank, *
    FROM product_revenue
)
SELECT * FROM ranked WHERE revenue_rank<=20 ORDER BY revenue_rank;

/* 2. Monthly revenue and prior-month / prior-year comparison */
WITH months AS (
    SELECT generate_series(
        date_trunc('month',MIN(order_purchase_timestamp)),
        date_trunc('month',MAX(order_purchase_timestamp)),
        interval '1 month'
    )::date AS month_start
    FROM olist_orders WHERE order_status='delivered'
), sales AS (
    SELECT date_trunc('month',o.order_purchase_timestamp)::date AS month_start,
           SUM(oi.price)::numeric(14,2) AS revenue
    FROM olist_orders o JOIN olist_order_items oi USING(order_id)
    WHERE o.order_status='delivered'
    GROUP BY 1
), spine AS (
    SELECT m.month_start, COALESCE(s.revenue,0)::numeric(14,2) AS revenue
    FROM months m LEFT JOIN sales s USING(month_start)
), lagged AS (
    SELECT *, LAG(revenue,1) OVER(ORDER BY month_start) AS prior_month,
              LAG(revenue,12) OVER(ORDER BY month_start) AS prior_year
    FROM spine
)
SELECT month_start,revenue,prior_month,prior_year,
       ROUND(100*(revenue-prior_month)/NULLIF(prior_month,0),2) AS mom_growth_pct,
       ROUND(100*(revenue-prior_year)/NULLIF(prior_year,0),2) AS yoy_growth_pct
FROM lagged ORDER BY month_start;

/* 3. Repeat customers — use customer_unique_id */
WITH customer_orders AS (
    SELECT c.customer_unique_id,COUNT(DISTINCT o.order_id) AS order_count
    FROM olist_customers c JOIN olist_orders o ON o.customer_id=c.customer_id
    WHERE o.order_status='delivered' AND c.customer_unique_id IS NOT NULL
    GROUP BY c.customer_unique_id
)
SELECT COUNT(*) AS unique_customers,
       COUNT(*) FILTER(WHERE order_count>1) AS repeat_customers,
       ROUND(100.0*COUNT(*) FILTER(WHERE order_count>1)/NULLIF(COUNT(*),0),2) AS repeat_rate_pct
FROM customer_orders;

/* 4. Average order value — aggregate line items to order grain first */
WITH order_revenue AS (
    SELECT o.order_id,SUM(oi.price)::numeric(14,2) AS revenue
    FROM olist_orders o JOIN olist_order_items oi USING(order_id)
    WHERE o.order_status='delivered'
    GROUP BY o.order_id
)
SELECT COUNT(*) AS delivered_orders,SUM(revenue) AS total_revenue,
       ROUND(AVG(revenue),2) AS average_order_value
FROM order_revenue;
