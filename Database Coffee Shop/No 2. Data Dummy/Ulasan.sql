DROP TABLE IF EXISTS ulasan CASCADE;
CREATE TABLE ulasan (
	id_ulasan SERIAL PRIMARY KEY,
	rating INT CHECK (rating BETWEEN 1 AND 5) ,
	komentar TEXT,
	tanggal_ulasan DATE
) ;
INSERT INTO ulasan (rating, komentar, tanggal_ulasan)
SELECT
	(random() * 4 + 1) ::int,
	'Komentar ke-' || gs,
	DATE '2024-01-01' + (gs % 365)
FROM generate_series(1, 100) AS gs;