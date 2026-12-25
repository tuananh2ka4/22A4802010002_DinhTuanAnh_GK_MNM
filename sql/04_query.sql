-- Cau 3.1
SELECT ma_sv, ho_ten, lop, nam_nhap_hoc
FROM sinh_vien
WHERE nam_nhap_hoc >= 2024
ORDER BY nam_nhap_hoc DESC, ho_ten ASC;

-- Cau 3.2
SELECT
    COUNT(*) AS so_ket_qua,
    ROUND(AVG(diem), 2) AS diem_tb,
    MAX(diem) AS diem_max
FROM ket_qua;

-- Cau 3.3
SELECT sv.ma_sv, sv.ho_ten, k.ten_khoa, sv.lop
FROM sinh_vien sv
JOIN khoa k ON sv.ma_khoa = k.ma_khoa
WHERE k.ten_khoa IN ('Cong nghe thong tin', 'Kinh te')
ORDER BY k.ten_khoa ASC, sv.ho_ten ASC;

-- Cau 3.4
SELECT
    sv.ma_sv,
    sv.ho_ten,
    ROUND(AVG(kq.diem), 2) AS diem_tb
FROM sinh_vien sv
JOIN ket_qua kq ON sv.ma_sv = kq.ma_sv
GROUP BY sv.ma_sv, sv.ho_ten
HAVING ROUND(AVG(kq.diem), 2) >= 8.0
ORDER BY diem_tb DESC, sv.ma_sv ASC;

-- Cau 3.5
SELECT ma_khoa, ten_khoa
FROM khoa
WHERE ma_khoa NOT IN (
    SELECT DISTINCT sv.ma_khoa
    FROM sinh_vien sv
    JOIN ket_qua kq ON sv.ma_sv = kq.ma_sv
    JOIN mon_hoc mh ON kq.ma_mh = mh.ma_mh
    WHERE mh.ten_mh = 'Co so du lieu'
)
ORDER BY ma_khoa ASC;
