SET client_encoding = 'UTF8';
-- DU LIEU MAU DE 4 (khong dau de tranh loi ma hoa). Chay SAU KHI da tao bang.
INSERT INTO khoa (ma_khoa, ten_khoa) VALUES
('CNTT', 'Cong nghe thong tin'),
('KT',   'Kinh te'),
('HOA',  'Hoa hoc'),
('MT',   'Moi truong'),
('NN',   'Ngoai ngu'),
('DL',   'Du lich');

INSERT INTO sinh_vien (ma_sv, ho_ten, lop, ma_khoa, nam_nhap_hoc) VALUES
('SV01', 'Nguyen Van Nam',  'CNTT25A', 'CNTT', 2025),
('SV02', 'Tran Thi Hoa',    'CNTT25A', 'CNTT', 2025),
('SV03', 'Le Van Tuan',     'CNTT23B', 'CNTT', 2023),
('SV04', 'Pham Thi Mai',    'KT24A',   'KT',   2024),
('SV05', 'Hoang Van Binh',  'KT22A',   'KT',   2022),
('SV06', 'Vu Thi Nga',      'HOA23A',  'HOA',  2023),
('SV07', 'Do Van Quan',     'MT24A',   'MT',   2024),
('SV08', 'Bui Thi Yen',     'HOA25A',  'HOA',  2025);

INSERT INTO mon_hoc (ma_mh, ten_mh, so_tin_chi) VALUES
('MH01', 'Tin hoc dai cuong',     3),
('MH02', 'Co so du lieu',         3),
('MH03', 'Lap trinh Java',        4),
('MH04', 'Kinh te vi mo',         3),
('MH05', 'Hoa dai cuong',         2),
('MH06', 'Tieng Anh 1',           3),
('MH07', 'Sinh thai moi truong',  2),
('MH08', 'Phap luat dai cuong',   2);

INSERT INTO ket_qua (ma_sv, ma_mh, diem) VALUES
('SV01', 'MH01', 8.5), ('SV01', 'MH02', 9.0), ('SV01', 'MH06', 7.5),
('SV02', 'MH01', 9.0), ('SV02', 'MH02', 8.0), ('SV02', 'MH03', 8.5),
('SV03', 'MH02', 6.5), ('SV03', 'MH03', 7.0),
('SV04', 'MH04', 7.5), ('SV04', 'MH06', 8.0),
('SV05', 'MH04', 5.5), ('SV05', 'MH06', 6.0),
('SV06', 'MH05', 8.0), ('SV06', 'MH06', 9.0),
('SV07', 'MH07', 7.0), ('SV07', 'MH05', 6.5),
('SV08', 'MH05', 8.5);
