create database SQL03_TranDinhDung_2026
use SQL03_TranDinhDung_2026
exec sp_helpdb SQL03_TranDinhDung_2026
-- tao bang hang hoa
create table HANGHOA (
	MAHANG char(10) primary key not null,
	TENHANG nvarchar(20) not null, GIA_N float(20) not null, GIA_X float(20), 
	DONVITINH nvarchar(20) not null, NOISX nvarchar (20), GHICHU nvarchar(20));
exec sp_help HANGHOA ;
-- tao bang khach hang
create table KHACHHANG (
	MAKHACH char (10) primary key not null,
	TENKHACH nvarchar (10) not null , DIACHI nvarchar(10) not null , DIENTHOAI varchar (10), 
	EMAIL VARCHAR (30));
	DROP TABLE KHACHHANG
exec sp_help KHACHHANG
--Tao bang nha cung cap
create table NHACUNGCAP (
	MANCC char(10) primary key not null,
	TENNCC nvarchar(20) not null , DIACHINCC nvarchar(15) not null, SODT nvarchar(10));
exec sp_help NHACUNGCAP
--tao bang phieu nhap 
create table PHIEUNHAP (
	SOPHIEU_N varchar(20) primary key not null , 
	MANCC char(10) references NHACUNGCAP(MANCC) not null, 
	MANHANG char(10) references HANGHOA(MAHANG) not null, 
	SL_NHAP int , NGAYNHAP date , TIEN_NHAP float);
exec sp_help PHIEUNHAP
-- tao bang phieu xuat 
create table PHIEUXUAT(
	SOPHIEU_X varchar(20) primary key not null , 
	MANHANG char(10) references HANGHOA(MAHANG) not null, 
	MAKHACH char(10) references KHACHHANG(MAKHACH) not null, 
	SL_XUAT int , NGAYXUAT date , TIEN_XUAT float);
exec sp_help PHIEUXUAT

INSERT INTO HANGHOA(MAHANG, TENHANG, GIA_N, GIA_X, DONVITINH, NOISX, GHICHU)
VALUES
('HH01', N'Bánh Oreo', 10000, 15000, N'Hộp', N'Việt Nam', N'Bánh ngọt'),
('HH02', N'Sữa Vinamilk', 7000, 10000, N'Hộp', N'Việt Nam', N'Sữa tươi'),
('HH03', N'Mì Hảo Hảo', 3000, 5000, N'Gói', N'Việt Nam', N'Mì ăn liền'),
('HH04', N'Nước Coca Cola', 8000, 12000, N'Chai', N'Mỹ', N'Nước giải khát'),
('HH05', N'Bánh Chocopie', 20000, 28000, N'Hộp', N'Hàn Quốc', N'Bánh socola');
INSERT INTO KHACHHANG(MAKHACH, TENKHACH, DIACHI, DIENTHOAI, EMAIL)
VALUES
('KH01', N'Anh', N'Hà Nội', '0901111111', 'anh@gmail.com'),
('KH02', N'Bình', N'Hải Phòng', '0902222222', 'binh@gmail.com'),
('KH03', N'Cường', N'Đà Nẵng', '0903333333', 'cuong@gmail.com'),
('KH04', N'Dũng', N'Hà Nội', '0904444444', 'dung@gmail.com'),
('KH05', N'Hà', N'Huế', '0905555555', 'ha@gmail.com'),
('KH06', N'Hùng', N'Nghệ An', '0906666666', 'hung@gmail.com'),
('KH07', N'Lan', N'Bắc Ninh', '0907777777', 'lan@gmail.com'),
('KH08', N'Mai', N'Hà Nam', '0908888888', 'mai@gmail.com'),
('KH09', N'Nam', N'Quảng Ninh', '0909999999', 'nam@gmail.com'),
('KH10', N'Tuấn', N'Cần Thơ', '0910000000', 'tuan@gmail.com');
INSERT INTO NHACUNGCAP (MANCC, TENNCC, DIACHINCC, SODT)
VALUES
('NCC1', N'CTY ABC', N'Hà Nội', '0901111111'),
('NCC2', N'CTY XYZ', N'Hồ Chí Minh', '0902222222'),
('NCC3', N'Hương Việt', N'Đà Nẵng', '0903333333'),
('NCC4', N'Nông sản', N'Cần Thơ', '0904444444');
INSERT INTO PHIEUNHAP (SOPHIEU_N, MANCC, MANHANG , SL_NHAP, NGAYNHAP, TIEN_NHAP)
VALUES
('PN01', 'NCC1', 'HH01', 50, '2026-03-01', 500000),
('PN02', 'NCC2', 'HH02', 30, '2026-03-02', 210000),
('PN03', 'NCC3', 'HH03', 100, '2026-03-03', 300000),
('PN04', 'NCC4', 'HH04', 40, '2026-03-04', 320000),
('PN05', 'NCC1', 'HH05', 20, '2026-03-05', 400000),
('PN06', 'NCC2', 'HH01', 60, '2026-03-06', 600000),
('PN07', 'NCC3', 'HH02', 35, '2026-03-07', 245000),
('PN08', 'NCC4', 'HH03', 80, '2026-03-08', 240000);
INSERT INTO PHIEUXUAT (SOPHIEU_X, MANHANG, MAKHACH, SL_XUAT, NGAYXUAT, TIEN_XUAT)
VALUES 
('PX01', 'HH01', 'KH01', 10, '2026-03-10', 150000),
('PX02', 'HH02', 'KH02', 5, '2026-03-11', 50000),
('PX03', 'HH03', 'KH03', 20, '2026-03-12', 100000),
('PX04', 'HH04', 'KH04', 15, '2026-03-13', 180000),
('PX05', 'HH05', 'KH05', 8, '2026-03-14', 224000),
('PX06', 'HH01', 'KH06', 12, '2026-03-15', 180000),
('PX07', 'HH02', 'KH07', 6, '2026-03-16', 60000),
('PX08', 'HH03', 'KH08', 25, '2026-03-17', 125000);

--them phieu nhap  kiem tra ma da ton tai chua
create or alter proc sp_them_phieunhap @SOPHIEU_N varchar(20), @MANCC varchar(20), @MANHANG varchar(20),
@SL_NHAP int, @NGAY date, @TIENNHAP float
as
begin
	if  exists (select SOPHIEU_N from PHIEUNHAP where SOPHIEU_N = @SOPHIEU_N)
		print N'Số phiếu nhập đã tồn tại'
	if not exists (select MANCC from NHACUNGCAP where MANCC = @MANCC)
		print N'Mã nhà cung cấp không tồn tại'
	if not exists (select MAHANG from HANGHOA where MAHANG = @MANHANG)
		print N'Mã hàng hóa không tồn tại'
	else 
		insert into PHIEUNHAP values
		(@SOPHIEU_N, @MANCC, @MANHANG, @SL_NHAP, @NGAY, @TIENNHAP)
		print N'Thêm phiếu nhập thành công'
end
exec sp_them_phieunhap 'PN09', 'NCC2', 'HH01', 100, '2026-03-09', 1000000

select * from PHIEUNHAP
--   Viết thủ tục thêm thông tin NHÀ CUNG CẤP, kiểm tra mã đã tồn tại trong hệ thống.
create or alter proc sp_them_nhacungcap
    @MANCC VARCHAR(20),
    @TENNCC NVARCHAR(20),
    @DIACHI NVARCHAR(15),
    @SODT NVARCHAR(10)
AS
BEGIN
    IF EXISTS (SELECT MANCC FROM NHACUNGCAP WHERE MANCC = @MANCC)
    BEGIN
        PRINT N'Mã nhà cung cấp đã tồn tại';
        RETURN;
    END
    IF @TENNCC IS NULL OR @DIACHI IS NULL
    BEGIN
        PRINT N'Dữ liệu không hợp lệ';
        RETURN;
    END
    INSERT INTO NHACUNGCAP
    VALUES (@MANCC, @TENNCC, @DIACHI, @SODT);

    PRINT N'Thêm nhà cung cấp thành công';
END
exec sp_them_nhacungcap 'NCC5', N'thuy sản', N'ha giang', '098462741'

select * from NHACUNGCAP
-- tạo View thông tin đầy đủ mặt hàng NHẬP
create or alter view v_thongtinnhaphang
as
select
	PN.SOPHIEU_N, PN.NGAYNHAP, HH.MAHANG, HH.TENHANG, HH.DONVITINH, HH.NOISX, NCC.MANCC, NCC.TENNCC, PN.SL_NHAP, HH.GIA_N, PN.TIEN_NHAP
from PHIEUNHAP PN, HANGHOA HH, NHACUNGCAP NCC
where PN.MANHANG = HH.MAHANG and PN.MANCC = NCC.MANCC

-- Viết thủ tục xóa thông tin khách hàng, kiểm tra mã đã tồn tại trong hệ thống.
create or alter view v_xoaKH
as
select
	PN.SOPHIEU_N, PN.NGAYNHAP, HH.MAHANG, HH.TENHANG, HH.DONVITINH, HH.NOISX, NCC.MANCC, NCC.TENNCC, PN.SL_NHAP, HH.GIA_N, PN.TIEN_NHAP
from PHIEUNHAP PN, HANGHOA HH, NHACUNGCAP NCC
where PN.MANHANG = HH.MAHANG and PN.MANCC = NCC.MANCC
go
create or alter proc sp_xoaKH @MAKHACH varchar(20)
as
begin
	if not exists (select MAKHACH from KHACHHANG where MAKHACH = @MAKHACH)
		print N'Mã khách hàng không tồn tại'
	if exists (select MAKHACH from PHIEUXUAT where MAKHACH = @MAKHACH)
		print N'Không thể xóa! Mã khách hàng đã có phiếu xuất'
	else
		delete from KHACHHANG where MAKHACH = @MAKHACH
		print N'Xóa khách hành thành công'
end
go
exec sp_xoaKH 'KH01'
exec sp_xoaKH 'KH10'
select * from KHACHHANG
--Viết thủ tục thống kê số lượng Nhập (lựa chọn 1) và số lượng Xuất (lựa chọn 2) theo từng năm.

create or alter proc sp_ThongKeNhapXuatTheoNam @LUACHON int --1: nhập, 2: xuất
as
begin
	if @LUACHON = 1
	begin
		select year(NGAYNHAP) as Nam, sum(SL_NHAP) as TongSLNHAP
		from PHIEUNHAP group by YEAR(NGAYNHAP) order by Nam;
	end
	if @LuaChon = 2
    begin
        select 
            year(NGAYXUAT) AS Nam, sum(SL_XUAT) AS TongSLXUAT
        FROM PHIEUXUAT
		group by year(NGAYXUAT) order by Nam;
    end
	else
    begin
        print N'Lựa chọn không hợp lệ! (1: Nhập, 2: Xuất)';
    end
end

exec sp_ThongKeNhapXuatTheoNam 1;
exec sp_ThongKeNhapXuatTheoNam 2;
--Viết Trigger tính tiền nhập khi có thêm phiếu nhập, khi sửa số lượng Nhập

create or alter trigger trg_tinh_tien_nhap on phieunhap
after insert, update
as
begin
    update PN
    set  PN.TIEN_NHAP = PN.SL_NHAP * HH.GIA_N
    from PHIEUNHAP PN, HANGHOA HH, inserted I
	where PN.MANHANG = HH.MAHANG and PN.SOPHIEU_N = I.SOPHIEU_N
end;
INSERT INTO PHIEUNHAP (SOPHIEU_N, MANCC, MANHANG, SL_NHAP, NGAYNHAP, TIEN_NHAP)
VALUES ('PN10', 'NCC1', 'HH01', 10, '2026-03-20', 0);
SELECT * FROM PHIEUNHAP WHERE 




