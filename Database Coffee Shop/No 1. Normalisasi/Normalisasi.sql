-- 1. Pelanggan
CREATE TABLE pelanggan (
    id_pelanggan SERIAL PRIMARY KEY,
    nama_pelanggan VARCHAR(100),
    no_handphone VARCHAR(20)
);

-- 2. Karyawan
CREATE TABLE karyawan (
    id_karyawan SERIAL PRIMARY KEY,
    nama_karyawan VARCHAR(100),
    jabatan VARCHAR(50),
    gaji NUMERIC
);

-- 3. Produk
CREATE TABLE produk (
    id_produk SERIAL PRIMARY KEY,
    nama_produk VARCHAR(100),
    harga NUMERIC
);

-- 4. Transaksi
CREATE TABLE transaksi (
    id_transaksi SERIAL PRIMARY KEY,
    id_pelanggan INT REFERENCES pelanggan(id_pelanggan),
    id_karyawan INT REFERENCES karyawan(id_karyawan),
    tanggal_transaksi DATE,
    total NUMERIC,
    metode VARCHAR(20)
);

-- 5. Memilih (detail transaksi)
CREATE TABLE memilih (
    id_transaksi INT REFERENCES transaksi(id_transaksi),
    id_produk INT REFERENCES produk(id_produk),
    jumlah INT,
    PRIMARY KEY (id_transaksi, id_produk)
);

-- 6. Bahan Baku
CREATE TABLE bahan_baku (
    id_bahan_baku SERIAL PRIMARY KEY,
    nama_bahan_baku VARCHAR(100),
    stok INT
);

-- 7. Menggunakan
CREATE TABLE menggunakan (
    id_bahan_baku INT REFERENCES bahan_baku(id_bahan_baku),
    id_produk INT REFERENCES produk(id_produk),
    id_karyawan INT REFERENCES karyawan(id_karyawan),
    tanggal_menggunakan DATE,
    PRIMARY KEY (id_bahan_baku, id_produk)
);

-- 8. Supplier
CREATE TABLE supplier (
    id_supplier SERIAL PRIMARY KEY,
    nama_supplier VARCHAR(100),
    alamat_supplier VARCHAR(200),
    no_telp_supplier VARCHAR(20)
);

-- 9. Restock
CREATE TABLE restock (
    id_bahan_baku INT REFERENCES bahan_baku(id_bahan_baku),
    id_supplier INT REFERENCES supplier(id_supplier),
    total_pembelian NUMERIC,
    tanggal_pembelian DATE,
    PRIMARY KEY (id_bahan_baku, id_supplier)
);

-- 10. Ulasan
CREATE TABLE ulasan (
    id_ulasan SERIAL PRIMARY KEY,
    platform VARCHAR(50),
    review_bintang INT
);

-- 11. Memberikan (relasi Pelanggan–Ulasan)
CREATE TABLE memberikan (
    id_ulasan INT REFERENCES ulasan(id_ulasan),
    id_pelanggan INT REFERENCES pelanggan(id_pelanggan),
    PRIMARY KEY (id_ulasan, id_pelanggan)
);
