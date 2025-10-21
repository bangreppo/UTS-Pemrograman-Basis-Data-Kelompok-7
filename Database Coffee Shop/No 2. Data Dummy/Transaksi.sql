DROP TABLE IF EXISTS transaksi CASCADE;
CREATE TABLE transaksi (
    id_transaksi SERIAL PRIMARY KEY,
    id_pelanggan INTEGER REFERENCES pelanggan (id_pelanggan),
    tanggal_transaksi DATE,
    total NUMERIC(12,2)
);

INSERT INTO transaksi (id_pelanggan, tanggal_transaksi, total)
SELECT
    FLOOR(random() * 1000 + 1)::INT AS id_pelanggan,
    DATE '2024-03-01' + (i - 1) AS tanggal_transaksi,
    ROUND((50000 + random() * 500000)::numeric, 2) AS total
FROM generate_series(1, 1000) AS s(i);
