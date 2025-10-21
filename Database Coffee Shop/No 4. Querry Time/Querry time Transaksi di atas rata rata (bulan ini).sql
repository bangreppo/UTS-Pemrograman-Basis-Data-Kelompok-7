EXPLAIN ANALYZE
SELECT 
    id_transaksi, total 
    tanggal_transaksi
FROM transaksi 
WHERE total > (
    SELECT AVG(total) 
    FROM transaksi 
    WHERE EXTRACT(MONTH FROM tanggal_transaksi) = EXTRACT(MONTH FROM CURRENT_DATE)
      AND EXTRACT(YEAR FROM tanggal_transaksi) = EXTRACT(YEAR FROM CURRENT_DATE)
);
