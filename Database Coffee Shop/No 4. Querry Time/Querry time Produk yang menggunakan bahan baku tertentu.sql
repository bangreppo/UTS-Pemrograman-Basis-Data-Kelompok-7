EXPLAIN ANALYZE
SELECT nama_produk 
FROM produk 
WHERE id_produk IN (
    SELECT id_produk 
    FROM menggunakan 
    WHERE id_bahan_baku = (
        SELECT id_bahan_baku 
        FROM bahan_baku 
        WHERE nama_bahan_baku = 'Bahan_2'
    )
);