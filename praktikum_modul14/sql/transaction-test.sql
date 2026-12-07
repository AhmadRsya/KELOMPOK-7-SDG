-- Skenario 1: transaksi berhasil
START TRANSACTION;
UPDATE laporan
SET status = 'sedang diproses', id_admin = 1, tanggal_update = NOW()
WHERE id_laporan = 9 AND status = 'terkirim';
SELECT id_laporan, status, alasan_penolakan, id_admin, tanggal_update FROM laporan WHERE id_laporan = 9;
COMMIT;

-- Skenario 2: transaksi dibatalkan
START TRANSACTION;
UPDATE laporan
SET status = 'ditolak', alasan_penolakan = 'Laporan duplikat', id_admin = 1, tanggal_update = NOW()
WHERE id_laporan = 19;
SELECT id_laporan, status, alasan_penolakan, id_admin, tanggal_update FROM laporan WHERE id_laporan = 19;
ROLLBACK;

-- Skenario 3: beberapa operasi dalam satu transaksi
START TRANSACTION;
INSERT INTO laporan (id_pengguna, id_jenis, id_wilayah, deskripsi, lokasi, prioritas)
VALUES (55, 1, 5, 'Air PDAM keruh sejak pagi', 'Jl. Pahlawan, Oro-Oro Ombo', 'sedang');
SET @id_baru = LAST_INSERT_ID();
UPDATE pengguna SET total_laporan = total_laporan + 1 WHERE id_pengguna = 55;
COMMIT;

-- Skenario 4: transaksi dengan kesalahan 
START TRANSACTION;
INSERT INTO laporan (id_pengguna, id_jenis, id_wilayah, deskripsi, lokasi, prioritas)
VALUES (55, 4, 5, 'Sampah menumpuk di sungai', 'Bantaran Kali Madiun', 'tinggi');
SET @id_baru = LAST_INSERT_ID();
UPDATE pengguna SET total_laporan = total_laporan + 1 WHERE id_pengguna = 55;
