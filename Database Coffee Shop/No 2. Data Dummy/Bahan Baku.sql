DROP TABLE IF EXISTS bahan_baku CASCADE;
CREATE TABLE bahan_baku (
    id_bahan_baku SERIAL PRIMARY KEY,
    nama_bahan_baku VARCHAR(100),
    stok INT,
    satuan VARCHAR(50)
);
INSERT INTO bahan_baku (nama_bahan_baku, stok, satuan)
SELECT
    'Bahan_' || g AS nama_bahan_baku,
    (50 + floor(random() * 950))::int AS stok,
    (ARRAY['Meter','Roll','Pcs','Kg'])[ceil(random() * 5)] AS satuan
FROM generate_series(1, 100) AS g;