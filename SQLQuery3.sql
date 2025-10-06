
CREATE DATABASE QL_NhaSach
GO

USE QL_NhaSach
GO

CREATE TABLE tbl_Loai (
    MaLoai INT PRIMARY KEY IDENTITY(1,1),
    TenLoai NVARCHAR(100) NOT NULL
)
GO


CREATE TABLE tbl_NhaSanXuat (
    MaNSX INT PRIMARY KEY IDENTITY(1,1),
    TenNSX NVARCHAR(100) NOT NULL
)
GO

-- Bảng Khách hàng (Customer)CREATE TABLE tbl_KhachHang (
    MaKH INT PRIMARY KEY IDENTITY(1,1),
    HoTen NVARCHAR(100) NOT NULL,
    SoDienThoai VARCHAR(15) UNIQUE NOT NULL,
    MatKhau VARCHAR(50) NOT NULL 
)
GO


CREATE TABLE tbl_SanPham (
    MaSP INT PRIMARY KEY IDENTITY(1,1),
    TenSP NVARCHAR(200) NOT NULL,
    Gia DECIMAL(18, 0) NOT NULL,
    MoTa NVARCHAR(MAX),
    AnhSP VARCHAR(100),
    MaLoai INT,
    MaNSX INT,
    
    FOREIGN KEY (MaLoai) REFERENCES tbl_Loai(MaLoai),
    FOREIGN KEY (MaNSX) REFERENCES tbl_NhaSanXuat(MaNSX)
)
GO

-- Bảng Hóa đơn (Invoice)
CREATE TABLE tbl_HoaDon (
    MaHD INT PRIMARY KEY IDENTITY(1,1),
    NgayTao DATETIME DEFAULT GETDATE(),
    MaKH INT,
    TongTien DECIMAL(18, 0),

    FOREIGN KEY (MaKH) REFERENCES tbl_KhachHang(MaKH)
)
GO


CREATE TABLE tbl_CTHD (
    MaHD INT,
    MaSP INT,
    SoLuong INT NOT NULL,
    DonGia DECIMAL(18, 0) NOT NULL,
    
    PRIMARY KEY (MaHD, MaSP), 
    FOREIGN KEY (MaHD) REFERENCES tbl_HoaDon(MaHD),
    FOREIGN KEY (MaSP) REFERENCES tbl_SanPham(MaSP)
)
GO

INSERT INTO tbl_Loai (TenLoai) VALUES
(N'Sách giáo khoa'),
(N'Sách đại học'),
(N'Truyện tranh'),
(N'Từ điển');
GO


INSERT INTO tbl_NhaSanXuat (TenNSX) VALUES
(N'Nhà xuất bản Giáo Dục'),
(N'Nhà xuất bản Trẻ'),
(N'Nhà xuất bản Kim Đồng'),
(N'Nhà xuất bản Tổng hợp TP.HCM');
GO


INSERT INTO tbl_KhachHang (HoTen, SoDienThoai, MatKhau) VALUES
(N'Trần Văn An', '0909123456', '123'),
(N'Lê Thị Bình', '0987654321', '123');
GO

-- MaLoai: 1-SGK, 2-SĐH, 3-Truyện, 4-Từ điển
-- MaNSX: 1-NXB GD, 2-NXB Trẻ, 3-Kim Đồng, 4-NXB TH TPHCM
INSERT INTO tbl_SanPham (TenSP, Gia, MoTa, AnhSP, MaLoai, MaNSX) VALUES
(N'My First 1000 English Words', 56000, N'Cuốn sách giúp bé làm quen với 1000 từ tiếng Anh đầu tiên qua hình ảnh sinh động.', 'sach01.jpg', 4, 2),
(N'Từ điển Anh-Việt', 120900, N'Từ điển Anh-Việt với hơn 350.000 từ, cập nhật nhiều từ mới, chuyên ngành.', 'sach02.jpg', 4, 4),
(N'Từ điển Hoa-Việt', 81000, N'Từ điển Hoa-Việt dành cho người học và nghiên cứu tiếng Trung.', 'sach03.jpg', 4, 4),
(N'Tâm lý học đám đông', 47000, N'Một tác phẩm kinh điển nghiên cứu về hành vi và tâm lý của con người khi ở trong đám đông.', 'sach04.jpg', 2, 2),
(N'Từ điển Việt-Anh', 34000, N'Từ điển Việt-Anh nhỏ gọn, tiện lợi cho việc tra cứu nhanh.', 'sach05.jpg', 4, 4),
(N'Sách giáo khoa Toán 12', 15000, N'Sách giáo khoa môn Toán lớp 12, chương trình chuẩn của Bộ Giáo dục và Đào tạo.', 'sgk_toan12.jpg', 1, 1),
(N'Doraemon - Tập 10', 22000, N'Cuộc phiêu lưu của chú mèo máy Doraemon và nhóm bạn Nobita.', 'doraemon10.jpg', 3, 3);
GO


DECLARE @MaHD_Moi INT;

-- Tạo hóa đơn mới
INSERT INTO tbl_HoaDon (MaKH) VALUES (1);
-- Lấy MaHD vừa tạo
SET @MaHD_Moi = SCOPE_IDENTITY();

INSERT INTO tbl_CTHD (MaHD, MaSP, SoLuong, DonGia) VALUES
(@MaHD_Moi, 2, 1, 120900), -
(@MaHD_Moi, 7, 2, 22000);  

UPDATE tbl_HoaDon
SET TongTien = (SELECT SUM(SoLuong * DonGia) FROM tbl_CTHD WHERE MaHD = @MaHD_Moi)
WHERE MaHD = @MaHD_Moi;
GO

PRINT 'TAO DU LIEU MAU THANH CONG!'
GO