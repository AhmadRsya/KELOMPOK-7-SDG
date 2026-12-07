USE airkita_modul14;

-- Q1: riwayat laporan Oro-Oro Ombo, Januari-Maret 2025, terbaru dulu.
-- Masalah: SELECT * (22 kolom, id_wilayah dan id_jenis ganda), DATE() pada kolom
-- (tidak sargable), filter lewat nama kelurahan, ORDER BY memicu filesort.
SELECT *
FROM laporan l
JOIN wilayah w ON l.id_wilayah = w.id_wilayah
JOIN jenis_masalah j ON l.id_jenis = j.id_jenis
WHERE w.kelurahan = 'Oro-Oro Ombo'
  AND DATE(l.tanggal_lapor) BETWEEN '2025-01-01' AND '2025-03-31'
ORDER BY l.tanggal_lapor DESC;

-- Pembanding jumlah baris Q1 (diharapkan 3043)
SELECT COUNT(*) AS jumlah_baris_Q1
FROM laporan l
JOIN wilayah w ON l.id_wilayah = w.id_wilayah
JOIN jenis_masalah j ON l.id_jenis = j.id_jenis
WHERE w.kelurahan = 'Oro-Oro Ombo'
  AND DATE(l.tanggal_lapor) BETWEEN '2025-01-01' AND '2025-03-31';

-- Q2: rekap laporan 2025 per kecamatan dan status (diharapkan 12 baris).
-- Masalah: YEAR() pada kolom, tanggal_lapor dan status tidak ada di indeks yang dipakai.
SELECT w.kecamatan, l.status, COUNT(*) AS total_laporan
FROM laporan l
JOIN wilayah w ON l.id_wilayah = w.id_wilayah
WHERE YEAR(l.tanggal_lapor) = 2025
GROUP BY w.kecamatan, l.status
ORDER BY w.kecamatan, l.status;

```
