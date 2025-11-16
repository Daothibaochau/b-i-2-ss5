-- Tạo database 
CREATE DATABASE IF NOT EXISTS qtkd2_ss6;
USE qtkd2_ss6;
-- Tạo bảng Sach nếu chưa tồn tại
CREATE TABLE IF NOT EXISTS Sach (
    MaSach VARCHAR(10) PRIMARY KEY,
    TenSach VARCHAR(255),
    TacGia VARCHAR(255),
    TheLoai VARCHAR(100),
    GiaBan INT
);
-- Thêm dữ liệu mẫu 
INSERT IGNORE INTO Sach (MaSach, TenSach, TacGia, TheLoai, GiaBan) VALUES
('SGK01', 'Đắc Nhân Tâm', 'Dale Carnegie', 'Kỹ năng sống', 120000),
('SVK02', 'Nhà Giả Kim', 'Paulo Coelho', 'Văn học', 89000),
('STN03', 'Lược Sử Loài Người', 'Yuval Noah Harari', 'Lịch sử', 150000),
('SKD04', 'Tư Duy Nhanh và Chậm', 'Daniel Kahneman', 'Kinh doanh', 99000);
-- Cập nhật giá bán sách "Tư Duy Nhanh và Chậm" (SKD04)
UPDATE Sach
SET GiaBan = 180000
WHERE MaSach = 'SKD04';
-- Cập nhật tên tác giả đúng cho "Nhà Giả Kim" (SVK02)
UPDATE Sach
SET TacGia = 'Paulo Coelho'
WHERE MaSach = 'SVK02';
-- Xóa cuốn "Đắc Nhân Tâm" (SGK01) khỏi hệ thống
DELETE FROM Sach
WHERE MaSach = 'SGK01';
-- Hiển thị danh sách còn lại
SELECT *
FROM Sach;


