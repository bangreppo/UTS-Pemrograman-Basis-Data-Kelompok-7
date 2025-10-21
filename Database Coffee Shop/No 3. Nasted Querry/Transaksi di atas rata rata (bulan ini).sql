SELECT id_transaksi, total, tanggal_transaksi 
FROM transaksi 
WHERE total > (
    SELECT AVG(total) 
    FROM transaksi 
    WHERE EXTRACT(MONTH FROM tanggal_transaksi) = EXTRACT(MONTH FROM CURRENT_DATE)
);