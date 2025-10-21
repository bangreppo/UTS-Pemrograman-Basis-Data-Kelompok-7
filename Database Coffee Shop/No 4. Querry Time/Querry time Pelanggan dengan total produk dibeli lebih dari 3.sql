EXPLAIN ANALYZE
SELECT 
    p.id_pelanggan,
    p.nama_pelanggan,
    (SELECT COUNT(*) 
     FROM memilih m 
     JOIN transaksi t ON m.id_transaksi = t.id_transaksi 
     WHERE t.id_pelanggan = p.id_pelanggan) as total_produk_dibeli
FROM pelanggan p
WHERE (SELECT COUNT(*) 
       FROM memilih m 
       JOIN transaksi t ON m.id_transaksi = t.id_transaksi 
       WHERE t.id_pelanggan = p.id_pelanggan) > 3
ORDER BY total_produk_dibeli DESC;