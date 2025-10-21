DROP TABLE IF EXISTS karyawan CASCADE;
CREATE TABLE karyawan (
    id_karyawan SERIAL PRIMARY KEY,
    nama_karyawan VARCHAR(100),
    jabatan VARCHAR(50),
    gaji NUMERIC(12,2)
);

INSERT INTO karyawan (nama_karyawan, jabatan, gaji)
SELECT
    'Karyawan_' || g AS nama_karyawan,
    (ARRAY['Kasir','Admin','Gudang','Manajer','Marketing','Kurir'])[ceil(random() * 6)] AS jabatan,
    ROUND((3000000 + random() * 4000000)::numeric, 2) AS gaji
FROM generate_series(1, 1000) AS g;
