EXPLAIN ANALYZE
SELECT nama_bahan_baku, stok 
FROM bahan_baku 
WHERE stok < (
    SELECT AVG(stok) * 0.3 FROM bahan_baku
);