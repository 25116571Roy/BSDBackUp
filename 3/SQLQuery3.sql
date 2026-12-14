USE rumahsakit_6571;
GO


---- 1
--SELECT nama, gaji FROM dokter_6571;

---- 2
--SELECT * FROM dokter_6571 WHERE nama = 'Ema Utami';

---- 3
--SELECT kd_dokter,  alamat FROM dokter_6571 WHERE nama = 'Emi Susanti';

---- 4
--SELECT kd_dokter + ' - ' + nama AS [KODE DOKTER - NAMA] FROM dokter_6571;

---- 5
--SELECT DISTINCT kd_dokter FROM jadwal_dokter_6571;

---- 6
--SELECT TOP 3 * FROM dokter_6571;

---- 7
--SELECT * FROM dokter_6571 ORDER BY nama ASC;

---- 8
--SELECT * FROM dokter_6571 ORDER BY nama DESC;

-- 9
SELECT * FROM dokter_6571 WHERE gaji BETWEEN 1000000 AND 2500000 ORDER BY gaji ASC;

---- 10. Tampilkan data pasien yang huruf depan namanya adalah R
--SELECT * FROM pasien_6571 WHERE nama LIKE 'R%';

---- 11. Tampilkan data penyakit yang huruf belakang namanya adalah N
--SELECT * FROM penyakit_6571 WHERE penyakit LIKE '%N';

---- 12. Tampilkan data obat yang mempunyai nama CTM
--SELECT * FROM obat_6571 WHERE obat = 'CTM';

---- 13. Tampilkan data dokter yang mempunyai nama dengan huruf kedua adalah U
--SELECT * FROM dokter_6571 WHERE nama LIKE '_U%';

---- 14. Tampilkan data dokter yang mempunyai alamat yogyakarta atau bandung
--SELECT * FROM dokter_6571 WHERE alamat IN ('Yogyakarta', 'Bandung');

---- 15. Tampilkan data pasien yang mempunyai nama huruf depan R dan huruf Belakang A
--SELECT * FROM pasien_6571 WHERE nama LIKE 'R%A';

---- 16. Tampilkan data pasien yang mempunyai nama huruf depan R atau huruf belakang A
--SELECT * FROM pasien_6571 WHERE nama LIKE 'R%' OR nama LIKE '%A';

---- 17. Tampilkan data pasien yang mempunyai alamat kota Yogyakarta
--SELECT * FROM pasien_6571 WHERE alamat = 'Yogyakarta';

---- 18. Tampilkan tanggal hari ini
--SELECT GETDATE() AS Tanggal_Hari_Ini;

---- 19. Tampilkan nama dokter dengan huruf capital UPPER
--SELECT UPPER(nama) AS Nama_Dokter FROM dokter_6571;

---- 20. Tampilkan nama dokter dengan huruf kecil semua LOWER
--SELECT LOWER(nama) AS Nama_Dokter FROM dokter_6571;

---- 21. Tampilkan berapa jumlah dokter yang ada
--SELECT COUNT(*) AS Jumlah_Dokter FROM dokter_6571;