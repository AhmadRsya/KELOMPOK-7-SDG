USE airkita_modul14;

-- Pastikan tabel memakai InnoDB
SELECT TABLE_NAME, ENGINE FROM information_schema.tables
WHERE table_schema = 'airkita_modul14' AND TABLE_NAME IN ('laporan', 'pengguna');

SELECT id_laporan, status, alasan_penolakan, id_admin, tanggal_update FROM laporan WHERE id_laporan = 9;

START TRANSACTION;
UPDATE laporan
SET status = 'sedang diproses', id_admin = 1, tanggal_update = NOW()
WHERE id_laporan = 9 AND status = 'terkirim';
SELECT id_laporan, status, alasan_penolakan, id_admin, tanggal_update FROM laporan WHERE id_laporan = 9;
COMMIT;

-- Setelah COMMIT perubahan tetap ada
SELECT id_laporan, status, alasan_penolakan, id_admin, tanggal_update FROM laporan WHERE id_laporan = 9;

```
