--CREATE DATABASE rumahsakit_6571
USE rumahsakit_6571
GO

--USE rumahsakit_6571;
--DROP TABLE IF EXISTS resep_6571;
--DROP TABLE IF EXISTS jadwal_dokter_6571;
--DROP TABLE IF EXISTS dokter_6571;
--DROP TABLE IF EXISTS pasien_6571;
--DROP TABLE IF EXISTS obat_6571;
--DROP TABLE IF EXISTS penyakit_6571;
--GO

--DELETE FROM resep_6571;
--DELETE FROM jadwal_dokter_6571;
--DELETE FROM pasien_6571;
--DELETE FROM obat_6571;
--DELETE FROM penyakit_6571;
--DELETE FROM dokter_6571;
--GO
CREATE TABLE dokter_6571 (
    kd_dokter varchar(5) PRIMARY KEY NOT NULL,
    nama varchar(30),
    gender char(1) CHECK (gender='L' OR gender='P'),
    alamat varchar(30),
    gaji numeric
);

CREATE TABLE pasien_6571 (
    kd_pasien varchar(5) PRIMARY KEY NOT NULL,
    nama varchar(30),
    gender char(1) CHECK (gender='L' OR gender='P'),
    alamat varchar(30),
    tanggal_lahir date,
    periksa int
);

CREATE TABLE obat_6571 (
    kd_obat varchar(5) PRIMARY KEY NOT NULL,
    obat varchar(30)
);

CREATE TABLE penyakit_6571 (
    kd_penyakit varchar(5) PRIMARY KEY NOT NULL,
    penyakit varchar(30)
);

CREATE TABLE jadwal_dokter_6571 (
    kd_jadwal varchar(5) PRIMARY KEY NOT NULL,
    hari varchar(10),
    shift varchar(15),
    kd_dokter varchar(5) FOREIGN KEY REFERENCES dokter_6571(kd_dokter)
);

CREATE TABLE resep_6571 (
    kd_resep int IDENTITY(1,1) PRIMARY KEY NOT NULL,
    hari varchar(10),
    tanggal datetime,
    kd_pasien varchar(5) FOREIGN KEY REFERENCES pasien_6571(kd_pasien),
    kd_penyakit varchar(5) FOREIGN KEY REFERENCES penyakit_6571(kd_penyakit),
    kd_obat varchar(5) FOREIGN KEY REFERENCES obat_6571(kd_obat),
    kd_dokter varchar(5) FOREIGN KEY REFERENCES dokter_6571(kd_dokter)
);