-- 1. DDL (Data Definition Language) - Modifikasi Struktur Tabel
-- Menambahkan kolom baru (add column) menambahkan kolom diskon pada tabel pelanggan
ALTER TABLE pelanggan 
ADD COLUMN tipe_member VARCHAR(20) DEFAULT 'Reguler';

-- mengubah tipe data kolom (modify column) Mengubah panjang karakter nomor telepon pelanggan
ALTER TABLE pelanggan 
MODIFY COLUMN no_telepon VARCHAR(20);

-- menghapus kolom (drop column) menghapus kolom email
ALTER TABLE pelanggan 
DROP COLUMN email;


-- 2. DML (Data Manipulation Language) - UPDATE & DELETE
-- mengubah data (update) Pelanggan menyelesaikan makan di meja MEJ03. Ubah status meja tersebut menjadi 'Tersedia' kembali.
UPDATE meja 
SET status_meja = 'Tersedia' 
WHERE id_meja = 'MEJ03';

-- menghapus data (delete) menghapus data menu Camilan "SNA19" (Kebab Mini) dari daftar menu
DELETE FROM menu 
WHERE id_menu = 'SNA19';

-- 3. Query SELECT (Single Table)
-- filter teks dengan (like) Menampilkan semua data menu yang memiliki nama kata mengandung unsur "Goreng".
SELECT id_menu, nama_menu, harga 
FROM menu 
WHERE nama_menu LIKE '%Goreng%'
ORDER BY harga DESC;

-- Pengelompokan Data & Agregasi (GROUP BY & HAVING) 
-- Menampilkan daftar jabatan karyawan beserta jumlah orangnya, namun hanya untuk jabatan yang memiliki staf lebih dari 2 orang.
SELECT jabatan, COUNT(*) AS jumlah_karyawan 
FROM karyawan 
GROUP BY jabatan
HAVING COUNT(*) > 2;

-- 4. JOIN Relasional Antar Tabel (Multi Table)
-- INNER JOIN (Relasi Pasti) Menampilkan rincian setiap item menu yang dipesan pada transaksi PES10, lengkap dengan nama menu dan harga satuannya.
SELECT 
    dp.id_pesanan, 
    m.nama_menu, 
    dp.jumlah, 
    m.harga AS harga_satuan, 
    dp.subtotal
FROM detail_pesanan dp
INNER JOIN menu m ON dp.id_menu = m.id_menu
WHERE dp.id_pesanan = 'PES10';

-- MULTI-JOIN (Lebih dari 3 Tabel)
-- Menampilkan daftar pembayaran yang sukses, mencakup ID Pembayaran, Tanggal, Nama Kasir yang melayani, dan Total Bayar.
SELECT 
    p.id_pembayaran, 
    p.tanggal_pembayaran, 
    k.nama_karyawan AS nama_kasir, 
    p.total_bayar, 
    p.metode_pembayaran
FROM pembayaran p
JOIN pesanan ps ON p.id_pesanan = ps.id_pesanan
JOIN karyawan k ON p.id_karyawan = k.id_karyawan;

-- 5. Subquery (Query Bersarang)
-- Subquery Berdiri Sendiri (Scalar Subquery)
-- Menampilkan menu makanan/minuman yang harganya di atas rata-rata harga seluruh menu di restoran.
SELECT id_menu, nama_menu, harga 
FROM menu 
WHERE harga > (SELECT AVG(harga) FROM menu)
ORDER BY harga ASC;

-- Subquery Menggunakan Operator IN
-- Menampilkan data pelanggan yang pernah melakukan transaksi dengan metode pembayaran 'QRIS'.
SELECT id_pelanggan, nama_pelanggan 
FROM pelanggan 
WHERE id_pelanggan IN (
    SELECT DISTINCT id_pelanggan 
    FROM pesanan 
    WHERE id_pesanan IN (
        SELECT id_pesanan 
        FROM pembayaran 
        WHERE metode_pembayaran = 'QRIS'
    )
);

-- 6. VIEW (Tabel Virtual Berbasis Keamanan/Kebutuhan Eksekutif)
-- menampilkan siapa yang memesan, di meja berapa, kapan, dan berapa totalnya.
CREATE VIEW view_pesanan AS
SELECT 
    p.id_pesanan,
    m.nomor_meja,
    pl.nama_pelanggan,
    p.total_harga,
    p.status_pesanan
FROM pesanan p
LEFT JOIN meja m ON p.id_meja = m.id_meja
LEFT JOIN pelanggan pl ON p.id_pelanggan = pl.id_pelanggan;

SELECT * FROM view_pesanan;