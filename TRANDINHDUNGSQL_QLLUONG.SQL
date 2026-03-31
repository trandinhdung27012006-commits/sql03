create database SQL_TRANDINHDUNG_QLLUONG
use  SQL_TRANDINHDUNG_QLLUONG
exec sp_helpdb SQL_TRANDINHDUNG_QLLUONG

create table PHUCAP (
	MAPC char(10) primary key not null,
	TENPC nvarchar(20) not null, MUCPC float(20) not null, GhiChu nvarchar(200));

create table DONVI (
	MADV char(10) primary key not null,
	TENDV nvarchar(100) not null , SoDT nvarchar(15) not null, DIACHI nvarchar(100), CHUCNANG nvarchar (50));

create table NHANVIEN (
	MaNV char(10) primary key not null,
	HoTenNV nvarchar(100) not null , HeSoLuong float (15) not null, MAPC char(10) references PHUCAP(MAPC) not null , 
	MADV char(10) references DONVI(MADV) not null, DIENTHOAI varchar(15) , DIACHI nvarchar (50));

create table LUONG (
	MaLuong nvarchar(10) primary key not null ,
	MaNV char(10) references NHANVIEN(MaNV) not null , Thang int , NAM int , LuongCB float , KhoanTang float , KhoangGiam float , ThucLinh float );

INSERT INTO PHUCAP (MAPC, TENPC, MUCPC, GhiChu)
VALUES
('PC01', N'Phụ cấp ăn trưa', 500000, N'Hỗ trợ ăn trưa'),
('PC02', N'Phụ cấp xăng xe', 300000, N'Hỗ trợ đi lại'),
('PC03', N'Phụ cấp điện thoại', 200000, N'Liên lạc công việc'),
('PC04', N'Phụ cấp trách nhiệm', 1000000, N'Cho quản lý'),
('PC05', N'Phụ cấp độc hại', 800000, N'Môi trường nguy hiểm'),
('PC06', N'Phụ cấp nhà ở', 1500000, N'Hỗ trợ thuê nhà'),
('PC07', N'Phụ cấp chuyên cần', 400000, N'Đi làm đầy đủ'),
('PC08', N'Phụ cấp làm đêm', 600000, N'Làm ca đêm'),
('PC09', N'Phụ cấp làm thêm', 700000, N'Tăng ca'),
('PC10', N'Phụ cấp khu vực', 900000, N'Vùng xa');
select * from PHUCAP

INSERT INTO DONVI (MADV, TENDV, SoDT, DiaChi, CHUCNANG)
VALUES
('DV01', N'Phòng Nhân sự', '0901234567', 'HANOI', 'QUAN LY NHAN SU'),
('DV02', N'Phòng Kế toán', '0912345678', 'HANOI','QUAN LI SO SACH'),
('DV03', N'Phòng IT', '0923456789', 'TPHCM','QUAN LI PHONG MAY'),
('DV04', N'Phòng Kinh doanh', '0934567890','TPHCM','KINH DOANH'),
('DV05', N'Phòng Marketing', '0945678901','HANOI',' MARKETTING');
SELECT * from DONVI

INSERT INTO NHANVIEN (MaNV, HoTenNV, HeSoLuong, MAPC, MADV, DIENTHOAI, DIACHI)
VALUES
('NV01', N'Nguyễn Văn A', 2.5, 'PC01', 'DV01', '0911111111', N'Hà Nội'),
('NV02', N'Trần Văn B', 3.0, 'PC02', 'DV02', '0922222222', N'HCM'),
('NV03', N'Lê Văn C', 2.8, 'PC03', 'DV03', '0933333333', N'Đà Nẵng'),
('NV04', N'Phạm Văn D', 3.2, 'PC04', 'DV04', '0944444444', N'Hải Phòng'),
('NV05', N'Hoàng Văn E', 2.6, 'PC05', 'DV05', '0955555555', N'Cần Thơ'),

('NV06', N'Nguyễn Văn F', 2.7, 'PC01', 'DV02', '0961111111', N'Hà Nội'),
('NV07', N'Trần Văn G', 3.1, 'PC02', 'DV03', '0972222222', N'HCM'),
('NV08', N'Lê Văn H', 2.9, 'PC03', 'DV04', '0983333333', N'Đà Nẵng'),
('NV09', N'Phạm Văn I', 3.3, 'PC04', 'DV05', '0994444444', N'Hải Phòng'),
('NV10', N'Hoàng Văn K', 2.4, 'PC05', 'DV01', '0905555555', N'Cần Thơ'),

('NV11', N'Nguyễn Văn L', 2.8, 'PC01', 'DV03', '0916666666', N'Hà Nội'),
('NV12', N'Trần Văn M', 3.0, 'PC02', 'DV04', '0927777777', N'HCM'),
('NV13', N'Lê Văn N', 2.7, 'PC03', 'DV05', '0938888888', N'Đà Nẵng'),
('NV14', N'Phạm Văn O', 3.2, 'PC04', 'DV01', '0949999999', N'Hải Phòng'),
('NV15', N'Hoàng Văn P', 2.5, 'PC05', 'DV02', '0950000000', N'Cần Thơ');
select * from NHANVIEN

INSERT INTO LUONG ( MaLuong, MaNV, Thang, NAM, LuongCB, KhoanTang, KhoangGiam, ThucLinh) 
VALUES
('L01', 'NV01', 1, 2026, 5000000, 500000, 200000, 0),
('L02', 'NV02', 1, 2026, 6000000, 400000, 300000, 0),
('L03', 'NV03', 1, 2026, 5500000, 300000, 100000, 0),
('L04', 'NV04', 1, 2026, 7000000, 600000, 200000, 0),
('L05', 'NV05', 1, 2026, 5200000, 200000, 100000, 0),

('L06', 'NV06', 1, 2026, 5300000, 300000, 150000, 0),
('L07', 'NV07', 1, 2026, 6100000, 500000, 200000, 0),
('L08', 'NV08', 1, 2026, 5800000, 400000, 150000, 0),
('L09', 'NV09', 1, 2026, 7200000, 600000, 250000, 0),
('L10', 'NV10', 1, 2026, 5100000, 200000, 100000, 0),

('L11', 'NV11', 1, 2026, 5600000, 300000, 150000, 0),
('L12', 'NV12', 1, 2026, 6000000, 400000, 200000, 0),
('L13', 'NV13', 1, 2026, 5400000, 300000, 100000, 0),
('L14', 'NV14', 1, 2026, 7100000, 500000, 200000, 0),
('L15', 'NV15', 1, 2026, 5200000, 200000, 100000, 0);
select * from LUONG

-- bai 2
-- A
SELECT MADV, TENDV,
       (SELECT COUNT(*)
        FROM NHANVIEN 
        WHERE NHANVIEN.MADV = DONVI.MADV) AS SoLuongNhanVien
FROM DONVI;

-- B
CREATE or alter VIEW V_Tonghopluong
AS
SELECT n.MaNV,n.HoTenNV,d.TENDV,p.TENPC,l.LuongCB,n.HeSoLuong,p.MUCPC,l.KhoanTang,l.KhoangGiam,l.Thang,l.NAM, 
(l.LuongCB*(n.HeSoLuong)+l.KhoanTang-l.KhoangGiam) as 'Thuc linh'
FROM NHANVIEN n, PHUCAP p,LUONG l,DONVI d
where n.MaNV=l.MaNV
and n.MAPC=p.MAPC
and n.MADV=d.MADV

select * from V_Tonghopluong
--C 
CREATE PROC SP_THEM_NV_LUONG
    @MaNV CHAR(10),
    @HoTen NVARCHAR(100),
    @HeSoLuong FLOAT,
    @MAPC CHAR(10),
    @MADV CHAR(10),
    @LuongCB FLOAT
AS
BEGIN
    IF EXISTS (SELECT * FROM NHANVIEN WHERE MaNV = @MaNV)
    BEGIN
        PRINT N'Nhân viên đã tồn tại'
        RETURN
    END

    INSERT INTO NHANVIEN
    VALUES (@MaNV, @HoTen, @HeSoLuong, @MAPC, @MADV, NULL, NULL)

    INSERT INTO LUONG(MaLuong, MaNV, Thang, NAM, LuongCB, KhoanTang, KhoangGiam, ThucLinh)
    VALUES ('L'+@MaNV, @MaNV, 1, 2026, @LuongCB, 0, 0, 0)
END
-- SUA XOA DONVI
CREATE PROC SP_SUA_DONVI
    @MADV CHAR(10),
    @TEN NVARCHAR(100)
AS
BEGIN
    UPDATE DONVI
    SET TENDV = @TEN
    WHERE MADV = @MADV
END

CREATE PROC SP_XOA_DONVI
    @MADV CHAR(10)
AS
BEGIN
    DELETE FROM DONVI
    WHERE MADV = @MADV
END


CREATE PROC SP_TINH_LUONG
AS
BEGIN
    UPDATE LUONG
    SET ThucLinh = LuongCB * 
                   (
                       (SELECT HeSoLuong 
                        FROM NHANVIEN 
                        WHERE NHANVIEN.MaNV = LUONG.MaNV)
                       +
                       (SELECT MUCPC 
                        FROM PHUCAP 
                        WHERE MAPC = 
                            (SELECT MAPC 
                             FROM NHANVIEN 
                             WHERE NHANVIEN.MaNV = LUONG.MaNV)
                       )
                   )
                   + KhoanTang - KhoangGiam
END

--TRIGGER

CREATE TRIGGER TRG_INSERT_LUONG
ON LUONG
AFTER INSERT
AS
BEGIN
    UPDATE LUONG
    SET ThucLinh = LuongCB *
                   (
                       (SELECT HeSoLuong 
                        FROM NHANVIEN 
                        WHERE NHANVIEN.MaNV = LUONG.MaNV)
                       +
                       (SELECT MUCPC 
                        FROM PHUCAP 
                        WHERE MAPC = 
                            (SELECT MAPC 
                             FROM NHANVIEN 
                             WHERE NHANVIEN.MaNV = LUONG.MaNV)
                       )
                   )
                   + KhoanTang - KhoangGiam
    WHERE MaLuong IN (SELECT MaLuong FROM inserted)
END

CREATE TRIGGER TRG_UPDATE_NV
ON NHANVIEN
AFTER UPDATE
AS
BEGIN
    UPDATE LUONG
    SET ThucLinh = LuongCB *
                   (
                       (SELECT HeSoLuong 
                        FROM NHANVIEN 
                        WHERE NHANVIEN.MaNV = LUONG.MaNV)
                       +
                       (SELECT MUCPC 
                        FROM PHUCAP 
                        WHERE MAPC = 
                            (SELECT MAPC 
                             FROM NHANVIEN 
                             WHERE NHANVIEN.MaNV = LUONG.MaNV)
                       )
                   )
                   + KhoanTang - KhoangGiam
    WHERE MaNV IN (SELECT MaNV FROM inserted)
END

