-- Cau 1: Tao co so du lieu gk_diemsv va 4 bang quan ly diem sinh vien
CREATE DATABASE gk_diemsv
    WITH ENCODING = 'UTF8';

-- Ket noi vao CSDL gk_diemsv khi chay bang psql
-- (Neu chay tren pgAdmin: chay lenh CREATE DATABASE truoc, sau do mo Query Tool tren gk_diemsv de chay cac lenh CREATE TABLE ben duoi)
\c gk_diemsv

SET client_encoding = 'UTF8';

-- 1. Bang khoa - Khoa
CREATE TABLE khoa (
    ma_khoa  VARCHAR(5)  PRIMARY KEY,
    ten_khoa VARCHAR(60) NOT NULL UNIQUE
);

-- 2. Bang sinh_vien - Sinh vien
CREATE TABLE sinh_vien (
    ma_sv        VARCHAR(10) PRIMARY KEY,
    ho_ten       VARCHAR(80) NOT NULL,
    lop          VARCHAR(20),
    ma_khoa      VARCHAR(5)  NOT NULL REFERENCES khoa(ma_khoa),
    nam_nhap_hoc INTEGER     NOT NULL DEFAULT 2025 CHECK (nam_nhap_hoc >= 2000)
);

-- 3. Bang mon_hoc - Mon hoc
CREATE TABLE mon_hoc (
    ma_mh      VARCHAR(10) PRIMARY KEY,
    ten_mh     VARCHAR(80) NOT NULL,
    so_tin_chi INTEGER     NOT NULL DEFAULT 3 CHECK (so_tin_chi > 0)
);

-- 4. Bang ket_qua - Ket qua hoc tap
CREATE TABLE ket_qua (
    ma_sv VARCHAR(10)  NOT NULL REFERENCES sinh_vien(ma_sv),
    ma_mh VARCHAR(10)  NOT NULL REFERENCES mon_hoc(ma_mh),
    diem  NUMERIC(4,2) NOT NULL CHECK (diem BETWEEN 0 AND 10),
    PRIMARY KEY (ma_sv, ma_mh)
);
