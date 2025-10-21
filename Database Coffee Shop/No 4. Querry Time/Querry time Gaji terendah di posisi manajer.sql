EXPLAIN ANALYZE
SELECT id_karyawan, nama_karyawan, jabatan, gaji
FROM karyawan 
WHERE id_karyawan = (
    SELECT id_karyawan 
    FROM karyawan 
    WHERE jabatan LIKE '%Manajer%' 
    ORDER BY gaji ASC 
    LIMIT 1
);