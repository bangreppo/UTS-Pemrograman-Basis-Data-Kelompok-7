EXPLAIN ANALYZE
SELECT nama_bahan_baku 
FROM bahan_baku 
WHERE id_bahan_baku IN (
    SELECT id_bahan_baku 
    FROM restock 
    GROUP BY id_bahan_baku 
    HAVING COUNT(*) > (
        SELECT AVG(count_restock) 
        FROM (
            SELECT COUNT(*) as count_restock 
            FROM restock 
            GROUP BY id_bahan_baku
        ) as subquery
    )
);