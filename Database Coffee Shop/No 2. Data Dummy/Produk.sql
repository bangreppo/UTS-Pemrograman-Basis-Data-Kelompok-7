DROP TABLE IF EXISTS produk CASCADE;
CREATE TABLE produk (
	id_produk SERIAL PRIMARY KEY,
	nama_produk VARCHAR (100) ,
	harga_rupiah TEXT,
	stok INT
);

INSERT INTO produk (nama_produk, harga_rupiah, stok)
SELECT
	'Produk' || i AS nama_produk,
	'Rp' || to_char (ROUND((10000 + random() * 40000):: numeric, 2), ' FM999,999,999.00') AS harga_rupiah,
	(10 + (random() * 90))::int AS stok
FROM generate_series (1, 10000) AS s(i);