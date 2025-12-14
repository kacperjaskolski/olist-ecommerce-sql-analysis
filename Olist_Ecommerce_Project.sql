
SELECT 
    MIN(order_purchase_timestamp) as data_start,
    MAX(order_purchase_timestamp) as data_koniec
FROM olist.olist_orders_dataset;


SELECT 
    SUM(price) as laczny_przychod
FROM olist.olist_order_items_dataset;


SELECT 
    COUNT(DISTINCT customer_unique_id) as liczba_klientow
FROM olist.olist_customers_dataset;


SELECT 
    TO_CHAR(order_purchase_timestamp::timestamp, 'YYYY-MM') as miesiac,
    COUNT(order_id) as liczba_zamowien
FROM olist.olist_orders_dataset
GROUP BY 1
ORDER BY 2 DESC;
SELECT 
    TO_CHAR(o.order_purchase_timestamp::timestamp, 'YYYY-MM') as miesiac,
    COUNT(o.order_id) as liczba_zamowien,
    SUM(oi.price) as przychod
FROM olist.olist_orders_dataset o
JOIN olist.olist_order_items_dataset oi 
    ON o.order_id = oi.order_id 
GROUP BY 1
ORDER BY 3 DESC;


SELECT 
    p.product_category_name as kategoria,
    COUNT(oi.order_id) as ilosc_sztuk,
    SUM(oi.price) as laczny_przychod
FROM olist.olist_order_items_dataset oi
JOIN olist.olist_products_dataset p 
    ON oi.product_id = p.product_id
GROUP BY 1
ORDER BY 3 DESC
LIMIT 10;