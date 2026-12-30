ALTER VIEW vw_ecommerce_master AS
SELECT 
    o.order_id,
    o.order_status,
    DATE(o.order_purchase_timestamp) AS purchase_date,
    c.customer_city,
    c.customer_state,
    p.product_category_name,
    i.price,
    i.freight_value,
    (i.price + i.freight_value) AS total_order_value,
    IFNULL(pay.payment_type, 'unknown') AS payment_type,
    r.review_score,
    DATEDIFF(o.order_delivered_customer_date, o.order_purchase_timestamp) AS actual_delivery_days,
    DATEDIFF(o.order_delivered_customer_date, o.order_estimated_delivery_date) AS delay_margin_days
FROM orders o
LEFT JOIN customers c ON TRIM(REPLACE(REPLACE(o.customer_id, '\r', ''), '\n', '')) = TRIM(REPLACE(REPLACE(c.customer_id, '\r', ''), '\n', ''))
LEFT JOIN order_items i ON TRIM(REPLACE(REPLACE(o.order_id, '\r', ''), '\n', '')) = TRIM(REPLACE(REPLACE(i.order_id, '\r', ''), '\n', ''))
LEFT JOIN products p ON TRIM(REPLACE(REPLACE(i.product_id, '\r', ''), '\n', '')) = TRIM(REPLACE(REPLACE(p.product_id, '\r', ''), '\n', ''))
LEFT JOIN (
    -- Satu metode bayar per pesanan (nilai terbesar), supaya item tidak terhitung dobel
    SELECT order_id, payment_type,
           ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY SUM(payment_value) DESC, payment_type) AS rn
    FROM order_payments
    GROUP BY order_id, payment_type
) pay ON pay.rn = 1 AND TRIM(REPLACE(REPLACE(o.order_id, '\r', ''), '\n', '')) = TRIM(REPLACE(REPLACE(pay.order_id, '\r', ''), '\n', ''))
LEFT JOIN (
    -- Satu ulasan per pesanan (yang terakhir dijawab)
    SELECT order_id, review_score,
           ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY review_answer_timestamp DESC, review_id DESC) AS rn
    FROM order_reviews
) r ON r.rn = 1 AND TRIM(REPLACE(REPLACE(o.order_id, '\r', ''), '\n', '')) = TRIM(REPLACE(REPLACE(r.order_id, '\r', ''), '\n', ''))
WHERE o.order_status = 'delivered';