SELECT 
    nama_karyawan,
    jabatan,
    gaji,
    (SELECT COUNT(*) + 1 
     FROM karyawan k2 
     WHERE k2.gaji > k1.gaji) as peringkat_gaji
FROM karyawan k1
ORDER BY gaji DESC;