--
-- PostgreSQL database dump
-- Database: gk_diemsv
--

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';
SET default_table_access_method = heap;

--
-- Name: khoa; Type: TABLE; Schema: public
--

CREATE TABLE public.khoa (
    ma_khoa character varying(5) NOT NULL,
    ten_khoa character varying(60) NOT NULL
);

--
-- Name: sinh_vien; Type: TABLE; Schema: public
--

CREATE TABLE public.sinh_vien (
    ma_sv character varying(10) NOT NULL,
    ho_ten character varying(80) NOT NULL,
    lop character varying(20),
    ma_khoa character varying(5) NOT NULL,
    nam_nhap_hoc integer DEFAULT 2025 NOT NULL,
    email character varying(100),
    CONSTRAINT sinh_vien_nam_nhap_hoc_check CHECK ((nam_nhap_hoc >= 2000))
);

--
-- Name: mon_hoc; Type: TABLE; Schema: public
--

CREATE TABLE public.mon_hoc (
    ma_mh character varying(10) NOT NULL,
    ten_mh character varying(80) NOT NULL,
    so_tin_chi integer DEFAULT 3 NOT NULL,
    CONSTRAINT mon_hoc_so_tin_chi_check CHECK ((so_tin_chi > 0))
);

--
-- Name: ket_qua; Type: TABLE; Schema: public
--

CREATE TABLE public.ket_qua (
    ma_sv character varying(10) NOT NULL,
    ma_mh character varying(10) NOT NULL,
    diem numeric(4,2) NOT NULL,
    CONSTRAINT ket_qua_diem_check CHECK (((diem >= (0)::numeric) AND (diem <= (10)::numeric)))
);

--
-- Data for Name: khoa; Type: TABLE DATA; Schema: public
--

INSERT INTO public.khoa (ma_khoa, ten_khoa) VALUES
('CNTT', 'Cong nghe thong tin'),
('KT', 'Kinh te'),
('HOA', 'Hoa hoc'),
('MT', 'Moi truong'),
('NN', 'Ngoai ngu'),
('DL', 'Du lich');

--
-- Data for Name: sinh_vien; Type: TABLE DATA; Schema: public
--

INSERT INTO public.sinh_vien (ma_sv, ho_ten, lop, ma_khoa, nam_nhap_hoc, email) VALUES
('SV01', 'Nguyen Van Nam', 'CNTT25A', 'CNTT', 2025, 'nam.nguyen@example.com'),
('SV02', 'Tran Thi Hoa', 'CNTT25A', 'CNTT', 2025, NULL),
('SV03', 'Le Van Tuan', 'CNTT23B', 'CNTT', 2023, NULL),
('SV04', 'Pham Thi Mai', 'KT24A', 'KT', 2024, NULL),
('SV05', 'Hoang Van Binh', 'KT22A', 'KT', 2022, NULL),
('SV06', 'Vu Thi Nga', 'HOA23A', 'HOA', 2023, NULL),
('SV07', 'Do Van Quan', 'MT24A', 'MT', 2024, NULL),
('SV08', 'Bui Thi Yen', 'HOA25A', 'HOA', 2025, NULL),
('SV09', 'Ngo Thi Thu', 'CNTT25B', 'CNTT', 2025, NULL);

--
-- Data for Name: mon_hoc; Type: TABLE DATA; Schema: public
--

INSERT INTO public.mon_hoc (ma_mh, ten_mh, so_tin_chi) VALUES
('MH01', 'Tin hoc dai cuong', 3),
('MH02', 'Co so du lieu', 3),
('MH03', 'Lap trinh Java', 4),
('MH04', 'Kinh te vi mo', 3),
('MH05', 'Hoa dai cuong', 2),
('MH06', 'Tieng Anh 1', 3),
('MH07', 'Sinh thai moi truong', 2);

--
-- Data for Name: ket_qua; Type: TABLE DATA; Schema: public
--

INSERT INTO public.ket_qua (ma_sv, ma_mh, diem) VALUES
('SV01', 'MH01', 8.50),
('SV01', 'MH02', 9.50),
('SV01', 'MH06', 7.50),
('SV02', 'MH01', 9.00),
('SV02', 'MH02', 8.50),
('SV02', 'MH03', 8.50),
('SV03', 'MH02', 7.00),
('SV03', 'MH03', 7.00),
('SV04', 'MH04', 7.50),
('SV04', 'MH06', 8.00),
('SV05', 'MH04', 5.50),
('SV05', 'MH06', 6.00),
('SV06', 'MH05', 8.00),
('SV06', 'MH06', 9.00),
('SV07', 'MH07', 7.00),
('SV07', 'MH05', 6.50),
('SV08', 'MH05', 8.50),
('SV09', 'MH01', 8.00),
('SV09', 'MH06', 7.00);

--
-- Constraints & Keys
--

ALTER TABLE ONLY public.khoa
    ADD CONSTRAINT khoa_pkey PRIMARY KEY (ma_khoa);

ALTER TABLE ONLY public.khoa
    ADD CONSTRAINT khoa_ten_khoa_key UNIQUE (ten_khoa);

ALTER TABLE ONLY public.sinh_vien
    ADD CONSTRAINT sinh_vien_pkey PRIMARY KEY (ma_sv);

ALTER TABLE ONLY public.mon_hoc
    ADD CONSTRAINT mon_hoc_pkey PRIMARY KEY (ma_mh);

ALTER TABLE ONLY public.ket_qua
    ADD CONSTRAINT ket_qua_pkey PRIMARY KEY (ma_sv, ma_mh);

ALTER TABLE ONLY public.sinh_vien
    ADD CONSTRAINT sinh_vien_ma_khoa_fkey FOREIGN KEY (ma_khoa) REFERENCES public.khoa(ma_khoa);

ALTER TABLE ONLY public.ket_qua
    ADD CONSTRAINT ket_qua_ma_sv_fkey FOREIGN KEY (ma_sv) REFERENCES public.sinh_vien(ma_sv);

ALTER TABLE ONLY public.ket_qua
    ADD CONSTRAINT ket_qua_ma_mh_fkey FOREIGN KEY (ma_mh) REFERENCES public.mon_hoc(ma_mh);

--
-- PostgreSQL database dump complete
--
