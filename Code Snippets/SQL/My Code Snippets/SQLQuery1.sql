creaate database sql3_qlsv
use sql3_qlsv
exec sp_helpdb sql3_qlsv
create table hedt(
mahe char(10) primary key not null,
tenhe varchar(100) not null,
so_nam int);
select * from hedt
exec sp_help hedt

insert into hedt( mahe, tenhe, so_nam)
values('dtcq',N'đào tạo chính quy' ,5);
insert into hedt values ( 'dttx',N'đào tạo từ xa

