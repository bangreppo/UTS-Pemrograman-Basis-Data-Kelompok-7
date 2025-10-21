EXPLAIN ANALYZE
SELECT nama_produk, harga_rupiah
FROM produk 
WHERE id_produk = (
    SELECT id_produk 
    FROM memilih 
    GROUP BY id_produk 
    ORDER BY COUNT(*) DESC 
    LIMIT 1
);