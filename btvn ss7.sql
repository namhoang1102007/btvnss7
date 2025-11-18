-- Bai 1-- 
create database san_pham
create table san_pham (
id int primary key,
ten_san_pham varchar(255),
danh_muc varchar(100),
gia_ban int,
so_luong_ton int
);
insert into san_pham
values ( 1 ,  'Máy tính xách tay Dell XPS 13' ,  'Máy tính xách tay' ,  28000000 ,  15 ),
( 2 ,  'iPhone 14 Pro Max' ,  'Điện thoại' ,  32000000 ,  30 ),
( 3 ,  'Bàn phím cơ Logitech' ,  'Phụ kiện' ,  2500000 ,  50 ),
( 4 ,  'Máy tính xách tay MacBook Air M2' ,  'Máy tính xách tay' ,  295000000,  20 ),
( 5 ,  'Samsung Galaxy S23 Ultra' ,  'Điện thoại' ,  26000000 ,  25 ),
( 6 ,  'Chuột không dây Fuhlen' ,  'Phụ kiện' ,  450000 ,  100 ),
( 7 ,  'Tai nghe Sony WH-1000XM5' ,  'Phụ kiện' ,  8500000 ,  40 ),
( 8 ,  'Máy tính xách tay HP Envy 15' ,  'Máy tính xách tay' ,  24000000 ,  18 );
select * 
from san_pham 
where gia_ban between 20000000 and 30000000;
select * 
from san_pham
where ten_san_pham like '%laptop%';
select count(*) as so_luong_phu_kien
from san_pham
where danh_muc = 'phu kien';
select * 
from san_pham 
order by 'gia_han' DESC
limit 3;
-- Bai 2--

create database quanlythuvien
create table sach  (
id int primary key,
tieu_de varchar(255),
tac_gia varchar(255),
the_loai varchar(100),
nam_xuat_ban int,
trang_thai varchar(50)
);
 insert into quanlythuvien 
 values ( 1 ,  'Dế Mèn thú lưu ký' ,  'Tô Hoài' ,  'Văn học' ,  1941 ,  'Có sẵn' ),
( 2 ,  'Cho tôi xin một vé đi tuổi thơ' ,  'Nguyễn Nhật Ánh' ,  'Văn học' ,  2008 ,  'Đã mượn' ),
( 3 ,  'Số đỏ' ,  'Vũ Trọng Phụng' ,  'Tiểu thuyết' ,  1936 ,  'Có sẵn' ),
( 4 ,  'Nhà giả kim' ,  'Paulo Coelho' ,  'Tiểu thuyết' ,  1988 ,  'Có sẵn' ),
( 5 ,  'Mắt biếc' ,  'Nguyễn Nhật Ánh' ,  'Văn học' ,  1990 ,  'Đã mượn' ),
( 6 ,  'Trên đường băng' ,  'Tony Buổi Sáng' ,  'Kỹ năng sống' ,  2015 ,  'Có sẵn' ),
( 7 ,  'Đắc nhân tâm' ,  'Dale Carnegie' ,  'Kỹ năng sống' ,  1936 ,  'Có sẵn' );
select * 
from sach 
where tac_gia = 'Nguyễn Nhật Ánh';
select * 
from sach 
where  the_loai in ('Văn học','Tiểu thuyết');
select count(*) AS so_sach_da_muon 
from sach 
where trang_thai = 'Đã mượn'; 
select * 
from sach 
order by nam_xuat_ban ASC 
limit 2;

-- Bai 3--

create database phim
create table phim (
id  INT primary key, 
tieu_de  VARCHAR ( 255 ),
dao_dien  VARCHAR ( 255 ),
nam_phat_hanh  INT ,
the_loai  VARCHAR ( 100 ),
diem_danh_gia  DECIMAL ( 3 ,  1 )
);
insert into phim 
values ( 1 ,  'Khởi đầu' ,  'Christopher Nolan' ,  2010 ,  'Khoa học viễn tưởng' ,  8.8 ),
( 2 ,  'Hiệp sĩ bóng đêm' ,  'Christopher Nolan' ,  2008 ,  'Hành động' ,  9.0 ),
( 3 ,  'Ký Sinh Trùng' ,  'Bong Joon Ho' ,  2019 ,  'Tâm lý' ,  8.5 ),
( 4 ,  'Mắt Biếc' ,  'Victor Vũ' ,  2019 ,  'Lãng mạn' ,  7.8 ),
( 5 ,  'Interstellar' ,  'Christopher Nolan' ,  2014 ,  'Khoa học Viễn tưởng' ,  8.6 ),
( 6 ,  'Avengers: Endgame' ,  'Anthony Russo' ,  2019 ,  'Hành động' ,  8.4 ),
( 7 ,  'Joker' ,  'Todd Phillips' ,  2019 ,  'Tâm lý' ,  8.4 );
select * 
from phim 
where dao_dien = 'Christopher Nolan';
select avg(diem_danh_gia) AS diem_trung_binh
from phim;
 select * 
 from phim 
 order by diem_danh_gia DESC 
 LIMIT 3;
-- Bai 4-- 

create database mon_an
create table mon_an (
id  INT primary key, 
ten_mon  VARCHAR ( 255 ),
danh_muc  VARCHAR ( 100 ),  -- 'Món chính', 'Khai vị', 'Tráng miệng', 'Đồ uống'
gia_tien  INT ,
trang_thai_phuc_vu  VARCHAR ( 50 )  -- 'Đang phục vụ', 'Tạm hãm'
);
insert into mon_an
values ( 1 ,  'Phở Bò Tái' ,  'Món chính' ,  50000 ,  'Đang phục vụ' ),
( 2 ,  'Cơm Gà Xối Mỡ' ,  'Món chính' ,  45000 ,  'Đang phục vụ' ),
( 3 ,  'Gỏi Cuốn Tôm Thịt' ,  'Khai vị' ,  30000 ,  'Đang phục vụ' ),
( 4 ,  'Bún Bò Huế' ,  'Món chính' ,  55000 ,  'Tạm bón' ),
( 5 ,  'Nước Cam Ép' ,  'Đồ uống' ,  25000 ,  'Đang phục vụ' ),
( 6 ,  'Chè Hạt Sen' ,  'Tráng miệng' ,  20000 ,  'Đang phục vụ' ),
( 7 ,  'Cà Phê Sữa Đá' ,  'Đồ uống' ,  22000 ,  'Đang phục vụ' ),
( 8 ,  'Bò Lúc Lắc' ,  'Món chính' ,  70000 ,  'Đang phục vụ' );
SELECT * 
FROM mon_an
where danh_muc in ('Món chính','Khai vị');
select * 
from mon_an
where trang_thai_phuc_vu = 'Đang phục vụ'
order by gia_tien ASC 
LIMIT 1;
Select * 
from mon_an
where ten_mon like '%bò%';
select * 
from mon_an
order by gia_tien ASC 
limit 3;