-- ============================================================================
-- CƠ SỞ DỮ LIỆU: QUẢN LÝ CỬA HÀNG NƯỚC HOA LUXURY (quanlynuochoa)
-- Hệ quản trị CSDL: Microsoft SQL Server
-- ============================================================================

IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'quanlynuochoa')
BEGIN
    CREATE DATABASE [quanlynuochoa];
END
GO

USE [quanlynuochoa];
GO

-- 1. XÓA BẢNG NẾU ĐÃ TỒN TẠI ĐỂ TẠO MỚI (THEO THỨ TỰ RÀNG BUỘC KHÓA NGOẠI)
IF OBJECT_ID('ChiTietDonHang', 'U') IS NOT NULL DROP TABLE ChiTietDonHang;
IF OBJECT_ID('DonHang', 'U') IS NOT NULL DROP TABLE DonHang;
IF OBJECT_ID('KhachHang', 'U') IS NOT NULL DROP TABLE KhachHang;
IF OBJECT_ID('NguoiDung', 'U') IS NOT NULL DROP TABLE NguoiDung;
IF OBJECT_ID('SanPham', 'U') IS NOT NULL DROP TABLE SanPham;
GO

-- 2.1. Bảng Sản phẩm (SanPham)
CREATE TABLE SanPham (
    MaSanPham INT IDENTITY(1,1) PRIMARY KEY, -- Khóa chính
    TenSanPham NVARCHAR(200),
    ThuongHieu NVARCHAR(100),
    GioiTinh NVARCHAR(20),
    DungTich INT,
    NongDo NVARCHAR(50),
    GiaBan DECIMAL(15,2),
    SoLuongTon INT,
    MoTa NVARCHAR(MAX),
    HinhAnh NVARCHAR(500),
    TrangThai BIT DEFAULT 1,
    NgayTao DATETIME2 DEFAULT SYSDATETIME()
);
GO

-- 2.4. Bảng người dùng (NguoiDung)
CREATE TABLE NguoiDung (
    MaNguoiDung INT IDENTITY(1,1) PRIMARY KEY, -- Khóa chính
    TenDangNhap VARCHAR(50) UNIQUE,            -- Tên đăng nhập là duy nhất
    MatKhau VARCHAR(255),
    Email VARCHAR(150) UNIQUE,                 -- Email là duy nhất
    VaiTro NVARCHAR(30) DEFAULT N'user',
    TrangThai BIT DEFAULT 1,
    NgayTao DATETIME2 DEFAULT SYSDATETIME(),
    NgayCapNhat DATETIME2,
    LanDangNhapCuoi DATETIME2
);
GO

-- 2.5. Bảng khách hàng (KhachHang)
CREATE TABLE KhachHang (
    MaKhachHang INT IDENTITY(1,1) PRIMARY KEY, -- Khóa chính
    HoTen NVARCHAR(150),
    MaNguoiDung INT UNIQUE,                    -- Khóa ngoại, Unique do quan hệ 1-1
    SoDienThoai VARCHAR(20) UNIQUE,            -- Số điện thoại duy nhất
    GioiTinh NVARCHAR(20),
    NgaySinh DATE,
    DiaChi NVARCHAR(500),
    AnhDaiDien NVARCHAR(500),
    TrangThai BIT DEFAULT 1,
    NgayDangKy DATETIME2 DEFAULT SYSDATETIME(),
    CONSTRAINT FK_KhachHang_NguoiDung FOREIGN KEY (MaNguoiDung) REFERENCES NguoiDung(MaNguoiDung)
);
GO

-- 2.2. Bảng Đơn hàng (DonHang)
CREATE TABLE DonHang (
    MaDonHang INT IDENTITY(1,1) PRIMARY KEY, -- Khóa chính
    MaKhachHang INT,                         -- Khóa ngoại
    TenNguoiNhan NVARCHAR(150),
    SoDienThoai VARCHAR(20),
    DiaChiGiaoHang NVARCHAR(500),
    NgayDatHang DATETIME2 DEFAULT SYSDATETIME(),
    TongTien DECIMAL(15,2),
    PhuongThucThanhToan NVARCHAR(50),
    TrangThaiDonHang NVARCHAR(50) DEFAULT N'cho-xac-nhan',
    GhiChu NVARCHAR(500),
    CONSTRAINT FK_DonHang_KhachHang FOREIGN KEY (MaKhachHang) REFERENCES KhachHang(MaKhachHang)
);
GO

-- 2.3. Bảng Chi tiết đơn hàng (ChiTietDonHang)
CREATE TABLE ChiTietDonHang (
    MaDonHang INT,                           -- Khóa ngoại (Một phần của khóa chính)
    MaSanPham INT,                           -- Khóa ngoại (Một phần của khóa chính)
    SoLuong INT,
    DonGia DECIMAL(15,2),
    PRIMARY KEY (MaDonHang, MaSanPham),      -- Khóa chính ghép
    CONSTRAINT FK_ChiTietDonHang_DonHang FOREIGN KEY (MaDonHang) REFERENCES DonHang(MaDonHang),
    CONSTRAINT FK_ChiTietDonHang_SanPham FOREIGN KEY (MaSanPham) REFERENCES SanPham(MaSanPham)
);
GO

-- ============================================================================
-- DỮ LIỆU KHỞI TẠO MẪU (SEED DATA)
-- ============================================================================

-- Thêm sản phẩm mẫu
SET IDENTITY_INSERT SanPham ON;
INSERT INTO SanPham (MaSanPham, TenSanPham, ThuongHieu, GioiTinh, DungTich, NongDo, GiaBan, SoLuongTon, MoTa, HinhAnh, TrangThai, NgayTao)
VALUES 
(1, N'Dior Sauvage Eau de Parfum', N'Dior', N'nam', 100, N'EDP', 2950000, 24, N'Mùi hương nam tính, mạnh mẽ và hoang dã với hương cam Bergamot, tiêu Tứ Xuyên và long diên hương quý phái.', N'https://images.unsplash.com/photo-1523293182086-7651a899d37f?auto=format&fit=crop&w=600&q=80', 1, SYSDATETIME()),
(2, N'Chanel Coco Mademoiselle', N'Chanel', N'nu', 100, N'EDP', 3850000, 18, N'Hương thơm phương Đông tươi trẻ, quyến rũ bất tận với cam tươi, hoa hồng Thổ Nhĩ Kỳ và hoắc hương sang trọng.', N'https://images.unsplash.com/photo-1588405748880-12d1d2a59f75?auto=format&fit=crop&w=600&q=80', 1, SYSDATETIME()),
(3, N'Gucci Bloom For Women', N'Gucci', N'nu', 100, N'EDP', 2800000, 15, N'Một vườn hoa ngát hương phong phú với hoa huệ trắng, hoa nhài Sambac và hoa dạ lý hương Rangoon thơm ngát.', N'https://images.unsplash.com/photo-1592945403244-b3fbafd7f539?auto=format&fit=crop&w=600&q=80', 1, SYSDATETIME()),
(4, N'Bleu de Chanel Parfum', N'Chanel', N'nam', 100, N'Parfum', 4250000, 12, N'Biểu tượng của sự thanh lịch vượt thời gian. Hương gỗ thơm nồng nàn và hổ phách sâu lắng, quyền lực.', N'https://images.unsplash.com/photo-1547887537-6158d64c35b3?auto=format&fit=crop&w=600&q=80', 1, SYSDATETIME()),
(5, N'Versace Eros Flame EDP', N'Versace', N'nam', 100, N'EDP', 2350000, 30, N'Hương thơm đam mê, rực lửa với cam quýt Ý, tiêu đen, hương thảo cùng tuyết tùng và vani Madagascar ấm áp.', N'https://images.unsplash.com/photo-1594035910387-fea47794261f?auto=format&fit=crop&w=600&q=80', 1, SYSDATETIME()),
(6, N'Tom Ford Black Orchid', N'Tom Ford', N'unisex', 100, N'EDP', 4600000, 10, N'Huyền bí, ma mị và xa hoa đỉnh cao với hoa phong lan đen, nấm truffle đen, hoắc hương và hương socola đen quyến rũ.', N'https://images.unsplash.com/photo-1528740561666-dc2479dc08ab?auto=format&fit=crop&w=600&q=80', 1, SYSDATETIME()),
(7, N'YSL Libre Eau de Parfum', N'Yves Saint Laurent', N'nu', 90, N'EDP', 3450000, 20, N'Hương thơm tôn vinh tự do tự tại với hoa oải hương Pháp kết hợp hoa cam Maroc thanh lịch và xạ hương quý.', N'https://images.unsplash.com/photo-1541643600914-78b084683601?auto=format&fit=crop&w=600&q=80', 1, SYSDATETIME()),
(8, N'Maison Francis Kurkdjian Baccarat Rouge 540', N'MFK', N'unisex', 70, N'Extrait', 7200000, 8, N'Tuyệt tác nước hoa niche sang trọng bậc nhất với hoa nhài Ai Cập, nghệ tây, gỗ tuyết tùng và long diên hương ấm áp.', N'https://images.unsplash.com/photo-1615397349754-cfa2066a298e?auto=format&fit=crop&w=600&q=80', 1, SYSDATETIME());
SET IDENTITY_INSERT SanPham OFF;
GO

-- Thêm người dùng & khách hàng mẫu
SET IDENTITY_INSERT NguoiDung ON;
INSERT INTO NguoiDung (MaNguoiDung, TenDangNhap, MatKhau, Email, VaiTro, TrangThai, NgayTao)
VALUES 
(1, 'admin', 'admin123', 'admin@luxuryperfume.vn', N'admin', 1, SYSDATETIME()),
(2, 'user1', '123456', 'nam.nguyen@gmail.com', N'user', 1, SYSDATETIME());
SET IDENTITY_INSERT NguoiDung OFF;
GO

SET IDENTITY_INSERT KhachHang ON;
INSERT INTO KhachHang (MaKhachHang, HoTen, MaNguoiDung, SoDienThoai, GioiTinh, NgaySinh, DiaChi, AnhDaiDien, TrangThai, NgayDangKy)
VALUES 
(1, N'Ban Quản Trị LUXURY Store', 1, '0988888888', N'Nam', '1990-01-01', N'Hà Nội, Việt Nam', NULL, 1, SYSDATETIME()),
(2, N'Nguyễn Hoàng Nam', 2, '0912345678', N'Nam', '1995-05-15', N'Tòa Landmark 81, 720A Điện Biên Phủ, P.22, Q.Bình Thạnh, TP.HCM', NULL, 1, SYSDATETIME());
SET IDENTITY_INSERT KhachHang OFF;
GO

-- Thêm đơn hàng mẫu
SET IDENTITY_INSERT DonHang ON;
INSERT INTO DonHang (MaDonHang, MaKhachHang, TenNguoiNhan, SoDienThoai, DiaChiGiaoHang, NgayDatHang, TongTien, PhuongThucThanhToan, TrangThaiDonHang, GhiChu)
VALUES 
(1, 2, N'Nguyễn Hoàng Nam', '0912345678', N'Tòa Landmark 81, 720A Điện Biên Phủ, P.22, Q.Bình Thạnh, TP.HCM', SYSDATETIME(), 2950000, N'COD - Thanh toán khi nhận hàng', N'cho-xac-nhan', N'Giao giờ hành chính');
SET IDENTITY_INSERT DonHang OFF;
GO

-- Thêm chi tiết đơn hàng mẫu
INSERT INTO ChiTietDonHang (MaDonHang, MaSanPham, SoLuong, DonGia)
VALUES 
(1, 1, 1, 2950000);
GO
