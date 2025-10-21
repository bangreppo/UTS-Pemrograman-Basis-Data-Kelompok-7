DROP TABLE IF EXISTS restock CASCADE;
CREATE TABLE restock (
    id_restock SERIAL PRIMARY KEY,
    id_supplier INT REFERENCES supplier(id_supplier),
    id_bahan_baku INT REFERENCES bahan_baku(id_bahan_baku),
    jumlah INT,
    tanggal_restock DATE
);

INSERT INTO restock (id_supplier, id_bahan_baku, jumlah, tanggal_restock)
SELECT
    FLOOR(random() * 10 + 1)::INT AS id_supplier,      
    FLOOR(random() * 10 + 1)::INT AS id_bahan_baku,    
    FLOOR(random() * 100 + 10)::INT AS jumlah,         
    (DATE '2024-01-01' + (random() * 365)::INT) AS tanggal_restock
FROM generate_series(1, 10);