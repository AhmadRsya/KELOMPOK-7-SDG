```sql
-- Modul 14 - Indeks gabungan untuk Q1 dan Q2
-- Berkas praktikum: a00-create-index.sql
USE airkita_modul14;

-- Urutan kolom:
--   id_wilayah    : dibandingkan dengan "=", jadi paling depan
--   tanggal_lapor : rentang dan ORDER BY, di tengah
--   status        : di belakang agar Q2 bisa dijawab dari indeks saja (covering)
CREATE INDEX idx_laporan_wilayah_tanggal_status
  ON laporan (id_wilayah, tanggal_lapor, status);

-- Perbarui statistik agar optimizer memakai angka terbaru
ANALYZE TABLE laporan;

-- Daftar indeks tabel laporan beserta kolom dan kardinalitasnya
SELECT index_name,
       GROUP_CONCAT(column_name ORDER BY seq_in_index) AS kolom,
       MAX(cardinality) AS kardinalitas
FROM information_schema.statistics
WHERE table_schema = 'airkita_modul14'
  AND table_name = 'laporan'
GROUP BY index_name
ORDER BY index_name;

-- PERHATIAN: saat indeks gabungan dibuat, MySQL otomatis menghapus
-- fk_laporan_wilayah (indeks bawaan FOREIGN KEY) karena FK bisa memakai indeks baru.
-- Akibatnya indeks baru tidak bisa langsung di-DROP (ERROR 1553). Untuk mengulang
-- pengujian, buat dulu indeks pengganti:
--   CREATE INDEX fk_laporan_wilayah ON laporan (id_wilayah);
--   DROP INDEX idx_laporan_wilayah_tanggal_status ON laporan;

```
