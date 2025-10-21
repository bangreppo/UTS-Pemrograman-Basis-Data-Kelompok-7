EXPLAIN ANALYZE
SELECT
    jabatan,
    MAX(gaji) as gaji_tertinggi,
    (SELECT nama_karyawan 
     FROM karyawan k2 
     WHERE k2.jabatan = k1.jabatan 
     ORDER BY k2.gaji DESC 
     LIMIT 1) as karyawan_tertinggi
FROM karyawan k1
GROUP BY jabatan
ORDER BY MAX(gaji) DESC;