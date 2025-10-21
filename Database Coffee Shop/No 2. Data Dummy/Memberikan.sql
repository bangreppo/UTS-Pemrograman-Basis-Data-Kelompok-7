DROP TABLE IF EXISTS memberikan CASCADE;
CREATE TABLE memberikan (
	id_memberikan SERIAL PRIMARY KEY,
	id_pelanggan INT REFERENCES pelanggan (id_pelanggan),
	id_ulasan INT REFERENCES ulasan (id_ulasan)
) ;
INSERT INTO memberikan (id_pelanggan, id_ulasan)
SELECT
	((i - 1) % 10000) + 1 AS id_pelanggan,
	FLOOR (random () * 100 + 1) :: INT AS id_ulasan
FROM generate_series (1, 100) AS s(i);