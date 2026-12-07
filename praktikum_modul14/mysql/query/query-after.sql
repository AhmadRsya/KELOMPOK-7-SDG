USE airkita_modul14;

-- Q1: id_wilayah = 5 (Oro-Oro Ombo, nilai dari dropdown kelurahan),
-- rentang tanggal setengah terbuka, hanya 7 kolom yang ditampilkan.
SELECT l.id_laporan, l.tanggal_lapor, w.kelurahan, j.nama_jenis,
       l.prioritas, l.status, l.lokasi
FROM laporan l
JOIN wilayah w ON w.id_wilayah = l.id_wilayah
JOIN jenis_masalah j ON j.id_jenis = l.id_jenis
WHERE l.id_wilayah = 5
  AND l.tanggal_lapor >= '2025-01-01'
  AND l.tanggal_lapor <  '2025-04-01'
ORDER BY l.tanggal_lapor DESC;

-- Pembanding jumlah baris Q1 (harus tetap 3043, sama dengan query awal)
SELECT COUNT(*) AS jumlah_baris_Q1 FROM (
  SELECT l.id_laporan, l.tanggal_lapor, w.kelurahan, j.nama_jenis,
         l.prioritas, l.status, l.lokasi
  FROM laporan l
  JOIN wilayah w ON w.id_wilayah = l.id_wilayah
  JOIN jenis_masalah j ON j.id_jenis = l.id_jenis
  WHERE l.id_wilayah = 5
    AND l.tanggal_lapor >= '2025-01-01'
    AND l.tanggal_lapor <  '2025-04-01'
  ORDER BY l.tanggal_lapor DESC
) AS hasil_q1;

-- Q2: YEAR() diganti rentang tanggal; hasil harus sama (12 baris).
SELECT w.kecamatan, l.status, COUNT(*) AS total_laporan
FROM wilayah w
JOIN laporan l ON l.id_wilayah = w.id_wilayah
WHERE l.tanggal_lapor >= '2025-01-01'
  AND l.tanggal_lapor <  '2026-01-01'
GROUP BY w.kecamatan, l.status
ORDER BY w.kecamatan, l.status;

```
