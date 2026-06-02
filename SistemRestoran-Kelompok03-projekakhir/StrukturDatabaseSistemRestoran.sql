CREATE DATABASE sistem_restoran;
USE sistem_restoran;

-- ==========================================
-- 1. TABEL MASTER (DATA UTAMA)
-- ==========================================

-- Tabel Kategori Menu
CREATE TABLE kategori (
    id_kategori VARCHAR(10) PRIMARY KEY,
    nama_kategori VARCHAR(100) NOT NULL
);

-- Tabel Menu (Terhubung ke Kategori)
CREATE TABLE menu (
    id_menu VARCHAR(10) PRIMARY KEY,
    nama_menu VARCHAR(100) NOT NULL,
    harga INT NOT NULL,
    id_kategori VARCHAR(10),
    FOREIGN KEY (id_kategori) REFERENCES kategori(id_kategori) ON DELETE SET NULL
);

-- Tabel Meja
CREATE TABLE meja (
    id_meja VARCHAR(10) PRIMARY KEY,
    nomor_meja VARCHAR(10) NOT NULL,
    kapasitas INT NOT NULL,
    status_meja VARCHAR(20) DEFAULT 'Tersedia' -- Tersedia, Terisi, Dipesan
);

-- Tabel Pelanggan
CREATE TABLE pelanggan (
    id_pelanggan VARCHAR(10) PRIMARY KEY,
    nama_pelanggan VARCHAR(100) NOT NULL,
    no_telepon VARCHAR(15),
    email VARCHAR(100)
);

-- Tabel Karyawan
CREATE TABLE karyawan (
    id_karyawan VARCHAR(10) PRIMARY KEY,
    nama_karyawan VARCHAR(100) NOT NULL,
    jabatan VARCHAR(50) NOT NULL, -- Kasir, Pelayan, Koki, Manajer
    no_telepon VARCHAR(15)
);


-- ==========================================
-- 2. TABEL TRANSAKSI
-- ==========================================

-- Tabel Pesanan (Header Transaksi)
CREATE TABLE pesanan (
    id_pesanan VARCHAR(10) PRIMARY KEY,
    id_meja VARCHAR(10),
    id_pelanggan VARCHAR(10),
    id_karyawan VARCHAR(10), -- Pelayan yang mencatat pesanan
    tanggal_pesanan DATE NOT NULL,
    total_harga INT DEFAULT 0,
    status_pesanan VARCHAR(20) DEFAULT 'Diproses', -- Diproses, Selesai, Dibatalkan
    FOREIGN KEY (id_meja) REFERENCES meja(id_meja) ON DELETE SET NULL,
    FOREIGN KEY (id_pelanggan) REFERENCES pelanggan(id_pelanggan) ON DELETE SET NULL,
    FOREIGN KEY (id_karyawan) REFERENCES karyawan(id_karyawan) ON DELETE SET NULL
);

-- Tabel Detail Pesanan (Rincian Menu yang Dibeli)
CREATE TABLE detail_pesanan (
    id_detail VARCHAR(10) PRIMARY KEY,
    id_pesanan VARCHAR(10),
    id_menu VARCHAR(10),
    jumlah INT NOT NULL,
    subtotal INT NOT NULL,
    FOREIGN KEY (id_pesanan) REFERENCES pesanan(id_pesanan) ON DELETE CASCADE,
    FOREIGN KEY (id_menu) REFERENCES menu(id_menu)
);

-- Tabel Pembayaran
CREATE TABLE pembayaran (
    id_pembayaran VARCHAR(10) PRIMARY KEY,
    id_pesanan VARCHAR(10),
    id_karyawan VARCHAR(10), -- Kasir yang menerima pembayaran
    tanggal_pembayaran DATETIME NOT NULL,
    metode_pembayaran VARCHAR(30) NOT NULL, -- Tunai, Debit, QRIS, Kredit
    total_bayar INT NOT NULL, -- Uang yang dibayarkan pelanggan
    kembalian INT DEFAULT 0,
    FOREIGN KEY (id_pesanan) REFERENCES pesanan(id_pesanan) ON DELETE RESTRICT,
    FOREIGN KEY (id_karyawan) REFERENCES karyawan(id_karyawan)
);


-- ==========================================
-- INSERT DATA TABEL MASTER (MINIMAL 20 DATA)
-- ==========================================

-- 1. Tabel Kategori
INSERT INTO kategori (id_kategori, nama_kategori) VALUES
('KAT01', 'Makanan Utama'),
('KAT02', 'Minuman'),
('KAT03', 'Camilan / Snack');

-- 2. Tabel Meja (20 data)
INSERT INTO menu (id_menu, nama_menu, harga, id_kategori) VALUES 
-- Kategori Makanan (KAT01)
('MAK01', 'Nasi Goreng Spesial', 25000, 'KAT01'),
('MAK02', 'Nasi Goreng Seafood', 30000, 'KAT01'),
('MAK03', 'Mie Goreng Jawa', 22000, 'KAT01'),
('MAK04', 'Mie Kuah Pedas Rempah', 23000, 'KAT01'),
('MAK05', 'Ayam Goreng Serundeng + Nasi', 28000, 'KAT01'),
('MAK06', 'Ayam Bakar Madu + Nasi', 30000, 'KAT01'),
('MAK07', 'Bebek Goreng Krispi + Nasi', 35000, 'KAT01'),
('MAK08', 'Sate Ayam Madura (10 Tusuk)', 25000, 'KAT01'),
('MAK09', 'Sate Kambing Muda (10 Tusuk)', 45000, 'KAT01'),
('MAK10', 'Soto Ayam Lamongan', 20000, 'KAT01'),
('MAK11', 'Rawon Daging Sapi Nguling', 32000, 'KAT01'),
('MAK12', 'Bakso Sapi Urat Spesial', 22000, 'KAT01'),
('MAK13', 'Gado-Gado Siram Bumbu Kacang', 18000, 'KAT01'),
('MAK14', 'Nasi Padang Rendang Daging', 30000, 'KAT01'),
('MAK15', 'Capcay Goreng Seafood', 25000, 'KAT01'),
('MAK16', 'Gurame Asam Manis (Per Porsi)', 55000, 'KAT01'),
('MAK17', 'Cumi Goreng Tepung Cabai Garam', 35000, 'KAT01'),
('MAK18', 'Fu Yung Hai Ayam', 24000, 'KAT01'),
('MAK19', 'Steak Ayam Saus Barbeque', 38000, 'KAT01'),
('MAK20', 'Sirloin Beef Steak', 75000, 'KAT01'),

-- Kategori Minuman (KAT02)
('MIN01', 'Es Teh Manis Jumbo', 6000, 'KAT02'),
('MIN02', 'Teh Hangat Melati', 5000, 'KAT02'),
('MIN03', 'Es Jeruk Peras Murni', 10000, 'KAT02'),
('MIN04', 'Jeruk Hangat', 9000, 'KAT02'),
('MIN05', 'Es Lemon Tea', 12000, 'KAT02'),
('MIN06', 'Lychee Ice Tea', 15000, 'KAT02'),
('MIN07', 'Matcha Latte Ice', 18000, 'KAT02'),
('MIN08', 'Choco Hazelnut Ice', 18000, 'KAT02'),
('MIN09', 'Kopi Susu Gula Aren', 15000, 'KAT02'),
('MIN10', 'Espresso Hot', 12000, 'KAT02'),
('MIN11', 'Americano Ice', 14000, 'KAT02'),
('MIN12', 'Cafe Latte Hot', 17000, 'KAT02'),
('MIN13', 'Cappuccino Ice', 18000, 'KAT02'),
('MIN14', 'Es Alpukat Kocok', 16000, 'KAT02'),
('MIN15', 'Jus Mangga Musiman', 14000, 'KAT02'),
('MIN16', 'Jus Strawberi Segar', 15000, 'KAT02'),
('MIN17', 'Es Campur Spesial', 18000, 'KAT02'),
('MIN18', 'Es Teler Resto', 19000, 'KAT02'),
('MIN19', 'Soda Gembira Nostalgia', 14000, 'KAT02'),
('MIN20', 'Air Mineral Botol 600ml', 5000, 'KAT02'),

-- Kategori Snack (KAT03)
('SNA01', 'Kentang Goreng Krispi', 15000, 'KAT03'),
('SNA02', 'Sosis Bakar Jumbo (2 Pcs)', 16000, 'KAT03'),
('SNA03', 'Mix Platter Garing', 25000, 'KAT03'),
('SNA04', 'Pisang Goreng Keju Susu', 14000, 'KAT03'),
('SNA05', 'Pisang Bakar Cokelat', 14000, 'KAT03'),
('SNA06', 'Roti Bakar Bandung', 16000, 'KAT03'),
('SNA07', 'Cireng Rujak Pedas', 12000, 'KAT03'),
('SNA08', 'Tahu Bakso Goreng (5 Pcs)', 15000, 'KAT03'),
('SNA09', 'Tahu Crispy Cabai Garam', 13000, 'KAT03'),
('SNA10', 'Singkong Goreng Keju', 13000, 'KAT03'),
('SNA11', 'Onion Ring Saus Mayo', 14000, 'KAT03'),
('SNA12', 'Dimsum Ayam Jamur (4 Pcs)', 18000, 'KAT03'),
('SNA13', 'Otak-Otak Goreng', 12000, 'KAT03'),
('SNA14', 'Singkong Thailand', 15000, 'KAT03'),
('SNA15', 'Jamur Crispy', 13000, 'KAT03'),
('SNA16', 'Pancake Es Krim', 20000, 'KAT03'),
('SNA17', 'Waffle Cokelat', 22000, 'KAT03'),
('SNA18', 'Lumpia Semarang (2 Pcs)', 14000, 'KAT03'),
('SNA19', 'Kebab Mini (2 Pcs)', 18000, 'KAT03'),
('SNA20', 'Calamari Rings', 25000, 'KAT03');

-- 3. Tabel Meja (20 data)
INSERT INTO meja (id_meja, nomor_meja, kapasitas, status_meja) VALUES
('MEJ01', 'M-01', 2, 'Tersedia'),
('MEJ02', 'M-02', 2, 'Tersedia'),
('MEJ03', 'M-03', 2, 'Terisi'),
('MEJ04', 'M-04', 2, 'Tersedia'),
('MEJ05', 'M-05', 4, 'Terisi'),
('MEJ06', 'M-06', 4, 'Dipesan'),
('MEJ07', 'M-07', 4, 'Tersedia'),
('MEJ08', 'M-08', 4, 'Terisi'),
('MEJ09', 'M-09', 4, 'Tersedia'),
('MEJ10', 'M-10', 6, 'Terisi'),
('MEJ11', 'M-11', 6, 'Tersedia'),
('MEJ12', 'M-12', 6, 'Dipesan'),
('MEJ13', 'M-13', 8, 'Tersedia'),
('MEJ14', 'M-14', 8, 'Terisi'),
('MEJ15', 'M-15', 10, 'Tersedia'),
('MEJ16', 'VIP-01', 4, 'Tersedia'),
('MEJ17', 'VIP-02', 4, 'Terisi'),
('MEJ18', 'VIP-03', 6, 'Tersedia'),
('MEJ19', 'VIP-04', 8, 'Tersedia'),
('MEJ20', 'VIP-05', 12, 'Dipesan');

-- 4. Tabel Pelanggan (20 data)
INSERT INTO pelanggan (id_pelanggan, nama_pelanggan, no_telepon, email) VALUES
('PEL01', 'Ahmad Subarjo', '081234567890', 'ahmad@email.com'),
('PEL02', 'Budi Santoso', '081234567891', 'budi@email.com'),
('PEL03', 'Citra Lestari', '081234567892', 'citra@email.com'),
('PEL04', 'Dewi Sartika', '081234567893', 'dewi@email.com'),
('PEL05', 'Eko Prasetyo', '081234567894', 'eko@email.com'),
('PEL06', 'Fanny Wijaya', '081234567895', 'fanny@email.com'),
('PEL07', 'Guntur Wibowo', '081234567896', 'guntur@email.com'),
('PEL08', 'Hany Handayani', '081234567897', 'hany@email.com'),
('PEL09', 'Indra Hermawan', '081234567898', 'indra@email.com'),
('PEL10', 'Joko Susilo', '081234567899', 'joko@email.com'),
('PEL11', 'Kevin Sanjaya', '082111222333', 'kevin@email.com'),
('PEL12', 'Larasati Putri', '082111222334', 'laras@email.com'),
('PEL13', 'Mahendra Putra', '082111222335', 'mahendra@email.com'),
('PEL14', 'Nadia Utami', '082111222336', 'nadia@email.com'),
('PEL15', 'Oki Setiawan', '082111222337', 'oki@email.com'),
('PEL16', 'Putri Rahayu', '082111222338', 'putri@email.com'),
('PEL17', 'Rian Hidayat', '082111222339', 'rian@email.com'),
('PEL18', 'Siti Aminah', '082111222340', 'siti@email.com'),
('PEL19', 'Taufik Hidayat', '082111222341', 'taufik@email.com'),
('PEL20', 'Vina Panduwinata', '082111222342', 'vina@email.com');

-- 4. Tabel Karyawan (20 data)
INSERT INTO karyawan (id_karyawan, nama_karyawan, jabatan, no_telepon) VALUES
('KAR01', 'Hendra Wijaya', 'Manajer', '085611112222'),
('KAR02', 'Rudi Tabuti', 'Kasir', '085611112223'),
('KAR03', 'Sinta Bella', 'Kasir', '085611112224'),
('KAR04', 'Chef Junaidi', 'Koki', '085611112225'),
('KAR05', 'Chef Renatta', 'Koki', '085611112226'),
('KAR06', 'Agus Susanto', 'Koki', '085611112227'),
('KAR07', 'Dimas Anggara', 'Pelayan', '085611112228'),
('KAR08', 'Siti Badriah', 'Pelayan', '085611112229'),
('KAR09', 'Rian D’Masiv', 'Pelayan', '085611112230'),
('KAR10', 'Zaskia Gotik', 'Pelayan', '085611112231'),
('KAR11', 'Anang Hermansyah', 'Pelayan', '085611112232'),
('KAR12', 'Ashanty Siddik', 'Pelayan', '085611112233'),
('KAR13', 'Sule Sutisna', 'Pelayan', '085611112234'),
('KAR14', 'Andre Taulany', 'Pelayan', '085611112235'),
('KAR15', 'Raffi Ahmad', 'Pelayan', '085611112236'),
('KAR16', 'Nagita Slavina', 'Kasir', '085611112237'),
('KAR17', 'Baim Wong', 'Pelayan', '085611112238'),
('KAR18', 'Paula Verhoeven', 'Pelayan', '085611112239'),
('KAR19', 'Deddy Corbuzier', 'Koki', '085611112240'),
('KAR20', 'Atta Halilintar', 'Pelayan', '085611112241');


-- ==========================================
-- INSERT DATA TABEL TRANSAKSI (MINIMAL 20 DATA)
-- ==========================================

-- 1. Tabel Pesanan (20 data)
INSERT INTO pesanan (id_pesanan, id_meja, id_pelanggan, id_karyawan, tanggal_pesanan, total_harga, status_pesanan) VALUES
('PES01', 'MEJ01', 'PEL01', 'KAR07', '2026-06-01', 31000, 'Selesai'),
('PES02', 'MEJ02', 'PEL02', 'KAR08', '2026-06-01', 40000, 'Selesai'),
('PES03', 'MEJ03', 'PEL03', 'KAR09', '2026-06-01', 43000, 'Diproses'),
('PES04', 'MEJ04', 'PEL04', 'KAR10', '2026-06-01', 37000, 'Selesai'),
('PES05', 'MEJ05', 'PEL05', 'KAR07', '2026-06-01', 71000, 'Diproses'),
('PES06', 'MEJ06', 'PEL06', 'KAR08', '2026-06-02', 30000, 'Selesai'),
('PES07', 'MEJ07', 'PEL07', 'KAR09', '2026-06-02', 50000, 'Selesai'),
('PES08', 'MEJ08', 'PEL08', 'KAR10', '2026-06-02', 80000, 'Diproses'),
('PES09', 'MEJ09', 'PEL09', 'KAR07', '2026-06-02', 26000, 'Selesai'),
('PES10', 'MEJ10', 'PEL10', 'KAR08', '2026-06-02', 123000, 'Diproses'),
('PES11', 'MEJ11', 'PEL11', 'KAR11', '2026-06-02', 53000, 'Selesai'),
('PES12', 'MEJ12', 'PEL12', 'KAR12', '2026-06-02', 34000, 'Selesai'),
('PES13', 'MEJ13', 'PEL13', 'KAR13', '2026-06-02', 65000, 'Selesai'),
('PES14', 'MEJ14', 'PEL14', 'KAR14', '2026-06-02', 91000, 'Diproses'),
('PES15', 'MEJ15', 'PEL15', 'KAR15', '2026-06-02', 150000, 'Selesai'),
('PES16', 'MEJ16', 'PEL16', 'KAR17', '2026-06-02', 45000, 'Dibatalkan'),
('PES17', 'MEJ17', 'PEL17', 'KAR18', '2026-06-02', 59000, 'Diproses'),
('PES18', 'MEJ18', 'PEL18', 'KAR20', '2026-06-02', 34000, 'Selesai'),
('PES19', 'MEJ19', 'PEL19', 'KAR11', '2026-06-02', 85000, 'Selesai'),
('PES20', 'MEJ20', 'PEL20', 'KAR13', '2026-06-02', 115000, 'Selesai');

-- 2. Tabel Detail Pesanan (25 data untuk rincian item)
INSERT INTO detail_pesanan (id_detail, id_pesanan, id_menu, jumlah, subtotal) VALUES
('DET01', 'PES01', 'MAK01', 1, 25000), -- Nasi Goreng Spesial
('DET02', 'PES01', 'MIN01', 1, 6000),  -- Es Teh Manis Jumbo
('DET03', 'PES02', 'MAK05', 1, 28000), -- Ayam Goreng Serundeng
('DET04', 'PES02', 'MIN05', 1, 12000), -- Es Lemon Tea
('DET05', 'PES03', 'MAK06', 1, 30000), -- Ayam Bakar Madu
('DET06', 'PES03', 'SNA09', 1, 13000), -- Tahu Crispy
('DET07', 'PES04', 'MAK03', 1, 22000), -- Mie Goreng Jawa
('DET08', 'PES04', 'MIN15', 1, 14000), -- Jus Mangga
('DET09', 'PES05', 'MAK16', 1, 55000), -- Gurame Asam Manis
('DET10', 'PES05', 'MIN02', 3, 16000), -- Teh Hangat Melati x3 (Pembulatan)
('DET11', 'PES06', 'MAK06', 1, 30000), -- Ayam Bakar Madu
('DET12', 'PES07', 'MAK17', 1, 35000), -- Cumi Goreng Tepung
('DET13', 'PES07', 'SNA14', 1, 15000), -- Singkong Thailand
('DET14', 'PES08', 'MAK20', 1, 75000), -- Sirloin Beef Steak
('DET15', 'PES08', 'MIN20', 1, 5000),  -- Air Mineral
('DET16', 'PES09', 'SNA12', 1, 18000), -- Dimsum Ayam
('DET17', 'PES09', 'MIN01', 1, 6000),  -- Es Teh
('DET18', 'PES10', 'MAK20', 1, 75000), -- Sirloin
('DET19', 'PES10', 'MAK19', 1, 38000), -- Steak Ayam
('DET20', 'PES10', 'MIN03', 1, 10000), -- Es Jeruk
('DET21', 'PES11', 'MAK11', 1, 32000), -- Rawon
('DET22', 'PES12', 'MAK12', 1, 22000), -- Bakso
('DET23', 'PES13', 'MAK09', 1, 45000), -- Sate Kambing
('DET24', 'PES14', 'MAK16', 1, 55000), -- Gurame
('DET25', 'PES15', 'MAK20', 2, 150000);-- Sirloin x2

-- 3. Tabel Pembayaran (Hanya untuk Pesanan yang sudah 'Selesai' - 14 Data Masuk)
INSERT INTO pembayaran (id_pembayaran, id_pesanan, id_karyawan, tanggal_pembayaran, metode_pembayaran, total_bayar, kembalian) VALUES
('PEM01', 'PES01', 'KAR02', '2026-06-01 13:00:00', 'Tunai', 50000, 19000),
('PEM02', 'PES02', 'KAR03', '2026-06-01 14:15:00', 'QRIS', 40000, 0),
('PEM03', 'PES04', 'KAR02', '2026-06-01 19:30:00', 'Debit', 37000, 0),
('PEM04', 'PES06', 'KAR03', '2026-06-02 11:45:00', 'Tunai', 50000, 20000),
('PEM05', 'PES07', 'KAR02', '2026-06-02 12:20:00', 'QRIS', 50000, 0),
('PEM06', 'PES09', 'KAR16', '2026-06-02 13:05:00', 'Tunai', 30000, 40000),
('PEM07', 'PES11', 'KAR03', '2026-06-02 13:40:00', 'Debit', 53000, 0),
('PEM08', 'PES12', 'KAR02', '2026-06-02 14:10:00', 'QRIS', 34000, 0),
('PEM09', 'PES13', 'KAR16', '2026-06-02 15:00:00', 'Kredit', 65000, 0),
('PEM10', 'PES15', 'KAR03', '2026-06-02 16:30:00', 'QRIS', 150000, 0),
('PEM11', 'PES18', 'KAR02', '2026-06-02 18:20:00', 'Tunai', 40000, 6000),
('PEM12', 'PES19', 'KAR16', '2026-06-02 19:15:00', 'Debit', 85000, 0),
('PEM13', 'PES20', 'KAR03', '2026-06-02 20:45:00', 'Tunai', 120000, 5000);
