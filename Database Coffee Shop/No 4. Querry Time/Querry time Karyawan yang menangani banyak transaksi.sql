EXPLAIN ANALYZE
SELECT nama_karyawan, jabatan
FROM karyawan
WHERE id_karyawan = (
       SELECT id_karyawan
	   FROM transaksi
	   GROUP BY id_karyawan
	   ORDER BY COUNT(*) DESC
	   LIMIT 1
);