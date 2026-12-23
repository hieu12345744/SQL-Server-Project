USE master;
GO

IF DB_ID(N'Đề 1- Đỗ Trọng Hiếu-12425082') IS NOT NULL
BEGIN
    ALTER DATABASE [Đề 1- Đỗ Trọng Hiếu-12425082] SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE [Đề 1- Đỗ Trọng Hiếu-12425082];
END
GO

CREATE DATABASE [Đề 1- Đỗ Trọng Hiếu-12425082];
GO
USE [Đề 1- Đỗ Trọng Hiếu-12425082];
GO

-- 
CREATE TABLE Khoa (
    MaKhoa  VARCHAR(10)   PRIMARY KEY,
    TenKhoa NVARCHAR(100) NOT NULL
);

CREATE TABLE BacSi (
    MaBS    VARCHAR(10)   PRIMARY KEY,
    HoTenBS NVARCHAR(100) NOT NULL,
    MaKhoa  VARCHAR(10)   NOT NULL,
    CONSTRAINT FK_BacSi_Khoa FOREIGN KEY (MaKhoa) REFERENCES Khoa(MaKhoa)
);

CREATE TABLE BenhNhan (
    MaBN     VARCHAR(10)   PRIMARY KEY,
    HoTenBN  NVARCHAR(100) NOT NULL,
    NgaySinh DATE          NOT NULL CHECK (NgaySinh <= GETDATE()),
    GioiTinh NVARCHAR(10)  NOT NULL CHECK (GioiTinh IN (N'Nam', N'Nữ')),
    DiaChi   NVARCHAR(200) NOT NULL
);

CREATE TABLE DichVu (
    MaDV   VARCHAR(10)   PRIMARY KEY,
    TenDV  NVARCHAR(150) NOT NULL,
    DonGia DECIMAL(18,2) NOT NULL CHECK (DonGia > 0)
);

CREATE TABLE KhamBenh (
    MaKham    VARCHAR(10)   PRIMARY KEY,
    MaBN      VARCHAR(10)   NOT NULL,
    MaBS      VARCHAR(10)   NOT NULL,
    MaDV      VARCHAR(10)   NOT NULL,
    NgayKham  DATE          NOT NULL,
    SoLuong   INT           NOT NULL CHECK (SoLuong > 0),
    TrangThai NVARCHAR(20)  NOT NULL CHECK (TrangThai IN (N'Chờ', N'Hoàn thành', N'Hủy')),
    CONSTRAINT FK_KhamBenh_BN FOREIGN KEY (MaBN) REFERENCES BenhNhan(MaBN),
    CONSTRAINT FK_KhamBenh_BS FOREIGN KEY (MaBS) REFERENCES BacSi(MaBS),
    CONSTRAINT FK_KhamBenh_DV FOREIGN KEY (MaDV) REFERENCES DichVu(MaDV)
);
GO

--
ALTER TABLE BenhNhan ADD DienThoai VARCHAR(10) NULL;
GO
EXEC sp_columns BenhNhan;
GO

-- CÂU 3: NHẬP DỮ LIỆU
INSERT INTO Khoa (MaKhoa, TenKhoa) VALUES
('K01', N'Nội tổng hợp'), ('K02', N'Ngoại khoa'), ('K03', N'Nhi khoa'), ('K04', N'Tim mạch'), ('K05', N'Mắt');

INSERT INTO BacSi (MaBS, HoTenBS, MaKhoa) VALUES
('BS01', N'Nguyễn Văn An',  'K01'), ('BS02', N'Trần Thị Bình',  'K02'), ('BS03', N'Lê Hoàng Cường', 'K03'),
('BS04', N'Phạm Minh Đức',  'K04'), ('BS05', N'Đỗ Thị Hạnh',    'K01');

INSERT INTO BenhNhan (MaBN, HoTenBN, NgaySinh, GioiTinh, DiaChi, DienThoai) VALUES
('BN01', N'Nguyễn Minh Châu', '1965-05-12', N'Nam', N'Hưng Yên',  '0912345601'),
('BN02', N'Nguyễn Thị Lan',   '1972-09-20', N'Nữ',  N'Hưng Yên',  '0912345602'),
('BN03', N'Trần Quốc Bảo',    '1990-03-15', N'Nam', N'Hà Nội',    '0912345603'),
('BN04', N'Lê Thu Thảo',      '1998-11-02', N'Nữ',  N'Hải Dương', '0912345604'),
('BN05', N'Nguyễn Đức Anh',   '1985-07-30', N'Nam', N'Hưng Yên',  '0912345605'),
('BN06', N'Phạm Thị Mai',     '2002-01-18', N'Nữ',  N'Thái Bình', '0912345606');

INSERT INTO DichVu (MaDV, TenDV, DonGia) VALUES
('DV01', N'Khám tổng quát', 200000), ('DV02', N'Siêu âm ổ bụng', 350000), ('DV03', N'Xét nghiệm máu',  500000),
('DV04', N'Chụp X-quang',    400000), ('DV05', N'Điện tâm đồ',     300000);

INSERT INTO KhamBenh (MaKham, MaBN, MaBS, MaDV, NgayKham, SoLuong, TrangThai) VALUES
('KB01', 'BN01', 'BS01', 'DV01', '2026-10-05', 1, N'Hoàn thành'),
('KB02', 'BN01', 'BS01', 'DV03', '2026-10-10', 2, N'Hoàn thành'),
('KB03', 'BN02', 'BS02', 'DV02', '2026-10-12', 1, N'Hoàn thành'),
('KB04', 'BN03', 'BS03', 'DV04', '2026-10-18', 2, N'Hoàn thành'),
('KB05', 'BN04', 'BS04', 'DV05', '2026-10-22', 1, N'Hoàn thành'),
('KB06', 'BN01', 'BS05', 'DV02', '2026-10-25', 1, N'Chờ'),
('KB07', 'BN02', 'BS02', 'DV01', '2026-10-26', 1, N'Hủy'),
('KB08', 'BN03', 'BS01', 'DV03', '2026-09-15', 1, N'Hoàn thành'),
('KB09', 'BN04', 'BS04', 'DV01', '2026-09-20', 1, N'Hoàn thành'),
('KB10', 'BN06', 'BS03', 'DV04', '2026-10-28', 1, N'Hoàn thành');
GO

-- 4
SELECT MaBN, HoTenBN, YEAR(NgaySinh) AS NamSinh
FROM BenhNhan
WHERE HoTenBN LIKE N'Nguyễn%' AND DiaChi LIKE N'%Hưng Yên%';
GO

--
SELECT kb.MaKham, bn.HoTenBN, bs.HoTenBS, dv.TenDV, kb.NgayKham,
       CAST(kb.SoLuong * dv.DonGia AS DECIMAL(18,2)) AS ThanhTien
FROM KhamBenh kb
JOIN BenhNhan bn ON kb.MaBN = bn.MaBN
JOIN BacSi bs    ON kb.MaBS = bs.MaBS
JOIN DichVu dv   ON kb.MaDV = dv.MaDV
WHERE kb.TrangThai = N'Hoàn thành' AND YEAR(kb.NgayKham) = 2026 AND MONTH(kb.NgayKham) = 10;
GO

--
SELECT k.MaKhoa, k.TenKhoa,
       COUNT(CASE WHEN kb.TrangThai = N'Hoàn thành' THEN kb.MaKham END) AS SoLuotKhamHoanThanh
FROM Khoa k
LEFT JOIN BacSi bs    ON k.MaKhoa = bs.MaKhoa
LEFT JOIN KhamBenh kb ON bs.MaBS = kb.MaBS
GROUP BY k.MaKhoa, k.TenKhoa
ORDER BY SoLuotKhamHoanThanh DESC, k.MaKhoa;
GO

--
SELECT TOP 3 bn.MaBN, bn.HoTenBN, SUM(kb.SoLuong * dv.DonGia) AS TongTien
FROM BenhNhan bn
JOIN KhamBenh kb ON bn.MaBN = kb.MaBN
JOIN DichVu dv   ON kb.MaDV = dv.MaDV
WHERE kb.TrangThai = N'Hoàn thành'
GROUP BY bn.MaBN, bn.HoTenBN
ORDER BY TongTien DESC;
GO

--
CREATE OR ALTER VIEW vw_BN_ChuaKham AS
SELECT bn.MaBN, bn.HoTenBN, YEAR(GETDATE()) - YEAR(bn.NgaySinh) AS Tuoi
FROM BenhNhan bn
WHERE NOT EXISTS (SELECT 1 FROM KhamBenh kb WHERE kb.MaBN = bn.MaBN);
GO
SELECT * FROM vw_BN_ChuaKham;
GO

-- 
CREATE OR ALTER PROCEDURE sp_ThemKhamBenh
    @MaKham VARCHAR(10), @MaBN VARCHAR(10), @MaBS VARCHAR(10), @MaDV VARCHAR(10),
    @NgayKham DATE, @SoLuong INT, @TrangThai NVARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM KhamBenh WHERE MaKham = @MaKham) BEGIN RAISERROR(N'Lỗi: MaKham đã tồn tại.', 16, 1); RETURN; END
    IF NOT EXISTS (SELECT 1 FROM BenhNhan WHERE MaBN = @MaBN) BEGIN RAISERROR(N'Lỗi: MaBN không tồn tại.', 16, 1); RETURN; END
    IF NOT EXISTS (SELECT 1 FROM BacSi WHERE MaBS = @MaBS) BEGIN RAISERROR(N'Lỗi: MaBS không tồn tại.', 16, 1); RETURN; END
    IF NOT EXISTS (SELECT 1 FROM DichVu WHERE MaDV = @MaDV) BEGIN RAISERROR(N'Lỗi: MaDV không tồn tại.', 16, 1); RETURN; END
    IF @SoLuong IS NULL OR @SoLuong <= 0 BEGIN RAISERROR(N'Lỗi: SoLuong phải lớn hơn 0.', 16, 1); RETURN; END
    IF @TrangThai NOT IN (N'Chờ', N'Hoàn thành', N'Hủy') BEGIN RAISERROR(N'Lỗi: TrangThai không hợp lệ.', 16, 1); RETURN; END

    INSERT INTO KhamBenh (MaKham, MaBN, MaBS, MaDV, NgayKham, SoLuong, TrangThai)
    VALUES (@MaKham, @MaBN, @MaBS, @MaDV, @NgayKham, @SoLuong, @TrangThai);
    PRINT N'Thêm lượt khám thành công.';
END;
GO

EXEC sp_ThemKhamBenh 'KB11', 'BN05', 'BS01', 'DV01', '2026-10-30', 1, N'Chờ';
GO

--
CREATE OR ALTER TRIGGER trg_KhamBenh_KiemTraNgayKham
ON KhamBenh
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (
        SELECT 1 FROM inserted i
        JOIN BenhNhan bn ON i.MaBN = bn.MaBN
        WHERE i.NgayKham < bn.NgaySinh
    )
    BEGIN
        ROLLBACK TRANSACTION;
        RAISERROR(N'Lỗi: NgayKham không được trước NgaySinh. Toàn bộ lô INSERT đã bị hủy.', 16, 1);
        RETURN;
    END
END;
GO
-- Test ket noi GitHub