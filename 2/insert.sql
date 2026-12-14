USE rumahsakit_6571;
GO

-- 1. Tabel dokter_6571
INSERT INTO dokter_6571 (kd_dokter, nama, gender, alamat, gaji) VALUES
('D0001', 'Ema Utami', 'P', 'Yogyakarta', 2500000),
('D0002', 'Suwanto Raharjo', 'L', 'Jakarta', 2000000),
('D0003', 'Emi Susanti', 'P', 'Semarang', 1500000),
('D0004', 'Andi Sunyoto', 'L', 'Bandung', 2000000),
('D0005', 'Emha Taufik Luthfi', 'L', 'Yogyakarta', 3000000);
GO

-- 2. Tabel pasien_6571
INSERT INTO pasien_6571 (kd_pasien, nama, gender, alamat, tanggal_lahir, periksa) VALUES
('P0001', 'Risa', 'P', 'Jakarta', '1985-12-10', 1),
('P0002', 'Janu', 'L', 'Surabaya', '1990-01-10', 2),
('P0003', 'Reva', 'P', 'Yogyakarta', '1986-11-09', 4),
('P0004', 'Didi', 'L', 'Surakarta', '1979-06-20', 3),
('P0005', 'Lativa', 'P', 'Purwokerto', '1980-09-11', 1),
('P0006', 'Fanie', 'L', 'Cilacap', '1980-08-11', 2),
('P0007', 'Putri', 'P', 'Yogyakarta', '1986-09-14', 5),
('P0008', 'Randi', 'L', 'Jakarta', '1988-04-27', 3),
('P0009', 'Daffa', 'L', 'Semarang', '1995-01-18', 2),
('P0010', 'Vika', 'P', 'Bandung', '1995-01-19', 4);
GO

-- 3. Tabel penyakit_6571
INSERT INTO penyakit_6571 (kd_penyakit, penyakit) VALUES
('K0001', 'Batuk'),
('K0002', 'Panu'),
('K0003', 'Kadas'),
('K0004', 'Kurap'),
('K0005', 'Konstipasi'),
('K0006', 'Migrain'),
('K0007', 'Tipus'),
('K0008', 'Hepatitis'),
('K0009', 'Diabetes'),
('K0010', 'Hipertensi');
GO

-- 4. Tabel obat_6571
INSERT INTO obat_6571 (kd_obat, obat) VALUES
('M0001', 'Antalgin'),
('M0002', 'Parasetamol'),
('M0003', 'CTM'),
('M0004', 'Antibiotik'),
('M0005', 'Salep'),
('M0006', 'Dulcolax'),
('M0007', 'Pacepil'),
('M0008', 'Imunolax'),
('M0009', 'Hiposetamol'),
('M0010', 'Metromex');
GO

-- 5. Tabel jadwal_dokter_6571
INSERT INTO jadwal_dokter_6571 (kd_jadwal, hari, shift, kd_dokter) VALUES
('A0001', 'Senin', 'Pagi', 'D0001'),
('A0002', 'Senin', 'Sore', 'D0002'),
('B0001', 'Selasa', 'Pagi', 'D0004'),
('B0002', 'Selasa', 'Sore', 'D0003'),
('C0001', 'Rabu', 'Pagi', 'D0001'),
('C0002', 'Rabu', 'Sore', 'D0005'),
('D0001', 'Kamis', 'Pagi', 'D0003'),
('D0002', 'Kamis', 'Sore', 'D0002'),
('E0001', 'Jum''at', 'Pagi', 'D0004'),
('E0002', 'Jum''at', 'Sore', 'D0001'),
('F0001', 'Sabtu', 'Pagi', 'D0003');
GO

-- 6. Tabel resep_6571
INSERT INTO resep_6571 (hari, tanggal, kd_pasien, kd_penyakit, kd_obat, kd_dokter) VALUES
('Senin', '2015-11-02', 'P0001', 'K0001', 'M0001', 'D0001'),
('Senin', '2015-11-02', 'P0002', 'K0001', 'M0001', 'D0002'),
('Senin', '2015-11-02', 'P0002', 'K0001', 'M0001', 'D0002'),
('Selasa', '2015-11-03', 'P0003', 'K0002', 'M0005', 'D0004'),
('Selasa', '2015-11-03', 'P0004', 'K0006', 'M0002', 'D0003'),
('Rabu', '2015-11-04', 'P0005', 'K0005', 'M0006', 'D0001'),
('Rabu', '2015-11-04', 'P0006', 'K0007', 'M0004', 'D0005'),
('Kamis', '2015-11-05', 'P0007', 'K0003', 'M0005', 'D0003'),
('Kamis', '2015-11-05', 'P0008', 'K0004', 'M0003', 'D0002'),
('Jum''at', '2015-11-06', 'P0009', 'K0008', 'M0008', 'D0004'),
('Jum''at', '2015-11-06', 'P0010', 'K0009', 'M0007', 'D0001'),
('Sabtu', '2015-11-07', 'P0001', 'K0010', 'M0009', 'D0003'),
('Sabtu', '2015-11-07', 'P0003', 'K0001', 'M0010', 'D0003');
GO