-- Query ini akan langsung mencetak file ke dalam folder Uploads MySQL
SELECT 
    'order_id', 'order_status', 'purchase_date', 'customer_city', 'customer_state', 
    'product_category_name', 'price', 'freight_value', 'total_order_value', 
    'payment_type', 'review_score', 'actual_delivery_days', 'delay_margin_days'
UNION ALL
SELECT * FROM vw_ecommerce_master
INTO OUTFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/data_dashboard_final.csv'
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n';