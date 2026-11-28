SELECT product_category_name, COUNT(*) as jumlah_transaksi
FROM vw_ecommerce_master
GROUP BY product_category_name
ORDER BY jumlah_transaksi DESC;