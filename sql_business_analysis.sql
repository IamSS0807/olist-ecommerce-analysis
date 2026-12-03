Create database if not exists olist_db;

select 'orders' as table_name, count(*) as row_count from orders
union all select 'order_items', count(*) from order_items
union all select 'order_payments', count(*) from order_payments
union all select 'order_reviews', count(*) from order_reviews
union all select 'customers', count(*) from customers
union all select 'products', count(*) from products;

CREATE INDEX idx_orders_order_id ON orders(order_id(50));
CREATE INDEX idx_orders_customer_id ON orders(customer_id(50));
CREATE INDEX idx_items_order_id ON order_items(order_id(50));
CREATE INDEX idx_items_product_id ON order_items(product_id(50));
CREATE INDEX idx_payments_order_id ON order_payments(order_id(50));
CREATE INDEX idx_reviews_order_id ON order_reviews(order_id(50));
CREATE INDEX idx_customers_customer_id ON customers(customer_id(50));
CREATE INDEX idx_products_product_id ON products(product_id(50));


select 
	count(distinct o.order_id) as total_delivered_orders,
    round(sum(oi.price + oi.freight_value), 2) as total_revenue,
    round(sum(oi.price + oi.freight_value) / count(distinct o.order_id), 2) as avg_order_value,
    round(sum(case when o.delivery_status = 'On-Time' then 1 else 0 end) * 100.0 / count(distinct o.order_id), 2) as on_time_pct
from orders o
join order_items oi on o.order_id = oi.order_id
where o.order_status = 'delivered';

SELECT 
    CASE 
        WHEN o.delay_days <= 0 THEN '1. On-Time / Early'
        WHEN o.delay_days BETWEEN 1 AND 3 THEN '2. 1-3 Days Late'
        WHEN o.delay_days BETWEEN 4 AND 7 THEN '3. 4-7 Days Late'
        ELSE '4. 8+ Days Late'
    END AS delay_bucket,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(AVG(r.review_score), 2) AS avg_review_score,
    ROUND(SUM(CASE WHEN r.review_score = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS one_star_pct
FROM orders o
JOIN order_reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered' AND o.delay_days IS NOT NULL
GROUP BY delay_bucket
ORDER BY delay_bucket;

SELECT 
    p.product_category_name_english AS category,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS product_revenue,
    ROUND(AVG(r.review_score), 2) AS avg_rating,
    ROUND(SUM(CASE WHEN o.delivery_status = 'Late' THEN 1 ELSE 0 END) * 100.0 / COUNT(DISTINCT o.order_id), 2) AS late_delivery_pct
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
LEFT JOIN order_reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
GROUP BY p.product_category_name_english
ORDER BY product_revenue DESC
LIMIT 10;


SELECT 
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(AVG(o.delivery_days), 1) AS avg_delivery_days,
    ROUND(AVG(o.delay_days), 1) AS avg_delay_days,
    ROUND(AVG(r.review_score), 2) AS avg_review_score,
    RANK() OVER (ORDER BY AVG(o.delay_days) DESC) AS delay_rank
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN order_reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered' AND o.delay_days IS NOT NULL
GROUP BY c.customer_state
HAVING COUNT(DISTINCT o.order_id) >= 100
ORDER BY delay_rank;

create or replace view vw_order_summary as 
select 
     o.order_id,
     o.order_status,
     o.order_purchase_timestamp,
     o.delivery_days,
     o.delay_days,
     o.delivery_status,
     c.customer_unique_id,
     c.customer_city,
     c.customer_state,
     r.review_score
from orders o
left join customers c on o.customer_id = c.customer_id
left join order_reviews r on o.order_id = r.order_id;