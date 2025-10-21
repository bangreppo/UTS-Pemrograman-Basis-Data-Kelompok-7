DROP TABLE IF EXISTS menggunakan CASCADE;
CREATE TABLE menggunakan (
    id_menggunakan SERIAL PRIMARY KEY,
    id_produk INT REFERENCES produk(id_produk),
    id_bahan_baku INT REFERENCES bahan_baku(id_bahan_baku),
    id_karyawan INT REFERENCES karyawan(id_karyawan),
    jumlah INT
);
INSERT INTO menggunakan (id_produk, id_bahan_baku, id_karyawan, jumlah)
SELECT
    (1 + floor(random() * 1000))::int AS id_produk,
    (1 + floor(random() * 100))::int AS id_bahan_baku,
    (1 + floor(random() * 1000))::int AS id_karyawan,
    (1 + floor(random() * 5))::int AS jumlah
FROM generate_series(1, 100);