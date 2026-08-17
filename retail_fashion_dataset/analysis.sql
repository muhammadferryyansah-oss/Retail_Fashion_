
USE retail_db;

-- 1. Matikan safe updates sementara agar bisa update data
SET SQL_SAFE_UPDATES = 0;

-- 2. Bersihkan nilai gender '???' di customer_data
UPDATE customer_data 
SET gender = 'Unknown' 
WHERE gender = '???';

-- 3. Bersihkan nilai kategori '???' di product_data
UPDATE product_data 
SET category = 'Uncategorized' 
WHERE category = '???';

-- 4. Bersihkan warna produk yang kosong
UPDATE product_data 
SET color = 'Unknown' 
WHERE color IS NULL OR TRIM(color) = '';


-- 5. Tambahkan baris master untuk store S999 (agar join sales tidak hilang)
INSERT INTO store_data (store_id, store_name, region, store_size_m2)
VALUES ('S999', 'Other / Online Channel', 'Unassigned', 0)
ON DUPLICATE KEY UPDATE store_name = 'Other / Online Channel';






-- Kasus 1: Profitabilitas Kategori Produk
SELECT
    p.category,
    COUNT(s.transaction_id) AS total_transaksi,
    SUM(s.quantity) AS total_qty_terjual,
    ROUND(SUM(s.quantity * p.list_price * (1 - COALESCE(s.discount, 0))), 2) AS total_net_revenue,
    ROUND(SUM(s.quantity * p.cost_price), 2) AS total_cogs,
    ROUND(
        SUM(s.quantity * p.list_price * (1 - COALESCE(s.discount, 0))) - SUM(s.quantity * p.cost_price), 
        2
    ) AS total_gross_profit
FROM sales_data s
JOIN product_data p ON s.product_id = p.product_id
WHERE s.returned = 0
GROUP BY p.category
ORDER BY total_gross_profit DESC;


-- kasus 2 Analisis Efisiensi Ukuran Toko

SELECT
    st.store_name,
    st.region,
    st.store_size_m2,
    ROUND(SUM(s.quantity * p.list_price * (1 - COALESCE(s.discount, 0))), 2) AS total_net_revenue,
    round(
        SUM(s.quantity * p.list_price * (1 - COALESCE(s.discount, 0))) / st.store_size_m2, 2
    ) AS revenue_per_m2
FROM store_data st
JOIN sales_data s ON st.store_id = s.store_id
JOIN product_data p ON s. product_id = p.product_id
WHERE st.store_size_m2 > 0 and s.returned = 0
GROUP BY st.store_name, st.region, st.store_size_m2
ORDER BY revenue_per_m2 DESC;


-- kasus 3 Segmentasi & Ranking Demografi Pelanggan

WITH customer_spending_ranked AS (
    SELECT 
        c.city,
        c.customer_id,
        c.age,
        c.gender,
        ROUND(SUM(s.quantity * p.list_price * (1 - COALESCE(s.discount, 0))), 2) AS total_spending,
        DENSE_RANK() OVER (
            PARTITION BY c.city 
            ORDER BY SUM(s.quantity * p.list_price * (1 - COALESCE(s.discount, 0))) DESC
        ) AS customer_rank
    FROM sales_data s
    JOIN customer_data c ON s.customer_id = c.customer_id
    JOIN product_data p ON s.product_id = p.product_id
    WHERE s.returned = 0
    GROUP BY c.city, c.customer_id, c.age, c.gender
)
SELECT 
    city,
    customer_id,
    age,
    gender,
    total_spending,
    customer_rank
FROM customer_spending_ranked
WHERE customer_rank <= 3
ORDER BY city ASC, customer_rank ASC;


-- Kasus 4: Deteksi Anomali & Tingkat Retur (Return Rate) per Supplier & Kategori
SELECT 
    p.supplier,
    CASE 
        WHEN p.category = '???' OR p.category IS NULL THEN 'Uncategorized'
        ELSE p.category 
    END AS category,
    COUNT(s.transaction_id) AS total_orders,
    SUM(s.returned) AS total_returned_orders,
    ROUND(SUM(s.returned) * 100.0 / COUNT(s.transaction_id), 2) AS return_rate_percentage
FROM sales_data s
JOIN product_data p ON s.product_id = p.product_id
GROUP BY p.supplier, category
HAVING COUNT(s.transaction_id) >= 500
ORDER BY return_rate_percentage DESC;
