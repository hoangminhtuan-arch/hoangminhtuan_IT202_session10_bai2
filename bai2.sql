-- tao database 
create database bai2_ss10;
use bai2_ss10;

-- tạo bảng patients
create table patients (
    patient_id int primary key auto_increment,
    full_name varchar(100),
    phone varchar(20),
    age int,
    address varchar(255)
);

-- 1 viết procedure để nạp dữ liệu 
delimiter //
create procedure seedpatients()
begin
    declare i int default 1;
    while i <= 500000 do
        insert into patients(full_name, phone, age, address)
        values (concat('patient ', i), concat('090', i), floor(rand()*100), 'ho chi minh city');
        set i = i + 1;
    end while;
end //
delimiter ;
call seedpatients();

-- 2 đo lường tốc độ truy vấn
-- 2.1 khi chưa có index:
explain select * from patients where phone = '090123456';
-- o cot type phai quet toan bo bang thoi gian se cham
-- 2.2 tạo index và đo lại:
create index idx_phone on patients(phone);
explain select * from patients where phone = '090123456';
-- o cot type la index chi kiem tra 1 dong thoi gian rat nhanh
-- bước 3: đo lường tốc độ ghi (insert 1.000 dòng)
delimiter //
create procedure testinsertspeed()
begin
    declare j int default 1;
    while j <= 1000 do
        insert into patients(full_name, phone, age, address)
        values ('test patient', concat('080', j), 30, 'hanoi');
        set j = j + 1;
    end while;
end //
delimiter ;
call testinsertspeed();
