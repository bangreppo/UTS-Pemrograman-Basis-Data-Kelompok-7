EXPLAIN ANALYZE
SELECT 
    rating,
    COUNT(*) as frekuensi,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM ulasan), 2) as persentase
FROM ulasan
GROUP BY rating
ORDER BY frekuensi DESC;