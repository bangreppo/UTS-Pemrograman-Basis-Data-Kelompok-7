DROP TABLE IF EXISTS supplier CASCADE;
CREATE TABLE supplier (
    id_supplier SERIAL PRIMARY KEY,
    nama_supplier VARCHAR(100),
    kontak VARCHAR(15),
    alamat TEXT
);

SELECT * FROM supplier;
INSERT INTO supplier (nama_supplier, kontak, alamat) VALUES
('PT Tekstil Jaya', '08122334455', 'Bandung'),
('CV Sumber Makmur', '082233445566', 'Jakarta'),
('UD Mega Abadi', '083334455667', 'Surabaya'),
('PT Bahan Maju', '081278945612', 'Yogyakarta'),
('CV Kain Indah', '082145678932', 'Solo'),
('PT Fashion Supply', '083167893421', 'Bekasi'),
('UD Jahit Sentosa', '081244556677', 'Depok'),
('CV Mega Sukses', '082199887766', 'Semarang'),
('PT Kreatif Nusantara', '083133355577', 'Malang'),
('CV Global Tex', '081298765432', 'Cimahi');