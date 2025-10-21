DROP TABLE IF EXISTS memilih CASCADE;
CREATE TABLE memilih (
    id_memilih SERIAL PRIMARY KEY,
    id_transaksi INT REFERENCES transaksi(id_transaksi),
    id_produk INT REFERENCES produk(id_produk),
    jumlah INT
);
INSERT INTO memilih (id_transaksi, id_produk, jumlah)
SELECT
    (1 + floor(random() * 1000))::int AS id_transaksi,
    (1 + floor(random() * 1000))::int AS id_produk,
    (1 + floor(random() * 5))::int AS jumlah
FROM generate_series(1, 10000);