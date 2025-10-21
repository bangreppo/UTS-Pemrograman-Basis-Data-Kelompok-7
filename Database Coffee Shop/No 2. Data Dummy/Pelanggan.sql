DROP TABLE IF EXISTS pelanggan CASCADE;
CREATE TABLE pelanggan (
	id_pelanggan SERIAL PRIMARY KEY,
	nama_pelanggan VARCHAR (100) ,
	no_handphone VARCHAR (15) ,
	email VARCHAR (100)
) ;
INSERT INTO pelanggan (nama_pelanggan, no_handphone, email)
SELECT
	'Pelanggan' || i,
	'08' || LPAD((62000000 + i):: text, 8, '0'),
	'pelanggan' || i || '@example.com'
FROM generate_series (1, 10000) AS s(i);