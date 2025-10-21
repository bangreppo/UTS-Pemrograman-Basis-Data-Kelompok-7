EXPLAIN ANALYZE
SELECT *
FROM transaksi t
WHERE t.total > (
  SELECT AVG(t2.total) FROM transaksi t2
);
