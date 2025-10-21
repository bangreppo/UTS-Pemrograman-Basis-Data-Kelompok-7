EXPLAIN ANALYZE
SELECT b.id_bahan_baku, b.nama_bahan_baku,
  (
    SELECT r2.id_supplier
    FROM restock r2
    WHERE r2.id_bahan_baku = b.id_bahan_baku
    GROUP BY r2.id_supplier
    LIMIT 1
  ) AS id_supplier
FROM bahan_baku b;