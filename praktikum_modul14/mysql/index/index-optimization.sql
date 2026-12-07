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
