# Bài thi giữa kỳ - Ứng dụng mã nguồn mở (Đề 04)

## 1. Thông tin sinh viên

- **Họ và tên:** `Đinh Tuấn Anh`
- **MSSV:** `22a4802010002`
- **Lớp:** `UDMNM-CaiThien`
- **Đề số:** `04`

## 2. Mô tả cơ sở dữ liệu

Cơ sở dữ liệu PostgreSQL tên **`gk_diemsv`** dùng để quản lý sinh viên, khoa, môn học và kết quả học tập của trường đại học, gồm 4 bảng:

- **`khoa`**: Lưu thông tin các khoa (`ma_khoa` khóa chính, `ten_khoa` duy nhất).
- **`sinh_vien`**: Lưu thông tin sinh viên (`ma_sv` khóa chính, `ho_ten`, `lop`, `ma_khoa` khóa ngoại tham chiếu `khoa(ma_khoa)`, `nam_nhap_hoc >= 2000` mặc định `2025`, và cột `email` được thêm ở Câu 2a).
- **`mon_hoc`**: Lưu danh sách môn học (`ma_mh` khóa chính, `ten_mh`, `so_tin_chi > 0` mặc định `3`).
- **`ket_qua`**: Lưu điểm học tập của sinh viên theo từng môn (`(ma_sv, ma_mh)` là khóa chính kép, tham chiếu `sinh_vien(ma_sv)` và `mon_hoc(ma_mh)`, `diem` từ `0` đến `10`).

## 3. Thứ tự chạy các file

Thực hiện tuần tự các file SQL trong thư mục `sql/` bằng `psql` (hoặc pgAdmin):

1. **Tạo cơ sở dữ liệu và 4 bảng:**
   ```bash
   psql -U postgres -f sql/01_create.sql
   ```
   *(Nếu dùng pgAdmin: chạy lệnh `CREATE DATABASE gk_diemsv;` trước, sau đó mở Query Tool trên database `gk_diemsv` để chạy các lệnh `CREATE TABLE`.)*

2. **Nạp dữ liệu mẫu:**
   ```bash
   psql -U postgres -d gk_diemsv -f sql/02_data.sql
   ```

3. **Chỉnh sửa cấu trúc và cập nhật dữ liệu (Câu 2):**
   ```bash
   psql -U postgres -d gk_diemsv -f sql/03_alter_update.sql
   ```

4. **Chạy các truy vấn dữ liệu (Câu 3):**
   ```bash
   psql -U postgres -d gk_diemsv -f sql/04_query.sql
   ```

## 4. Trích xuất dữ liệu

### 4.1. Xuất kết quả truy vấn câu 3.4 ra file CSV (`export/ketqua_cau3_4.csv`)

Chạy trong `psql` khi đang kết nối tới cơ sở dữ liệu `gk_diemsv`:

```sql
\copy (SELECT sv.ma_sv, sv.ho_ten, ROUND(AVG(kq.diem), 2) AS diem_tb FROM sinh_vien sv JOIN ket_qua kq ON sv.ma_sv = kq.ma_sv GROUP BY sv.ma_sv, sv.ho_ten HAVING ROUND(AVG(kq.diem), 2) >= 8.0 ORDER BY diem_tb DESC, sv.ma_sv ASC) TO 'export/ketqua_cau3_4.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
```

### 4.2. Sao lưu toàn bộ cơ sở dữ liệu `gk_diemsv` (`export/gk_diemsv_backup.sql`)

Chạy từ terminal (Command Prompt / PowerShell):

```bash
pg_dump -U postgres -d gk_diemsv -f export/gk_diemsv_backup.sql
```
