EXPLAIN ANALYZE
SELECT 
    nama_karyawan,
    jabatan,
    'Rp ' || TO_CHAR(gaji, 'FM999,999,999,999,999.00') AS gaji_rupiah
FROM karyawan k1
WHERE gaji > (
    SELECT AVG(k2.gaji)
    FROM karyawan k2
    WHERE k2.jabatan = k1.jabatan
);