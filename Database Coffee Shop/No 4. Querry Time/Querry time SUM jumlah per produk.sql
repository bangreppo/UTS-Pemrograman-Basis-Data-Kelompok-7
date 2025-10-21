EXPLAIN ANALYZE
SELECT pr.id_produk, pr.nama_produk, totals.total_jual
FROM produk pr
JOIN (
  SELECT m.id_produk, SUM(m.jumlah) AS total_jual
  FROM memilih m
  GROUP BY m.id_produk
) AS totals ON pr.id_produk = totals.id_produk
ORDER BY totals.total_jual DESC
LIMIT 10;
