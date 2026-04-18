CREATE DATABASE order_manage;
USE order_manage;

-- 1. Cấu trúc bảng ban đầu
CREATE TABLE SHIPPERS (
    ShipperID INT PRIMARY KEY AUTO_INCREMENT,
    ShipperName VARCHAR(255),
    Phone VARCHAR(20)
);

-- 2. DÒNG LỆNH LỖI 1: Hệ thống báo "Syntax Error"
-- Hãy tìm xem dấu nháy đơn đang bị thiếu ở đâu?
-- Lỗi : thiếu dấu nháy đơn ở dòng 15 chỗ 'giao hàng nhanh'
INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES ('Giao Hàng Nhanh', '0901234567');

-- 3. DÒNG LỆNH LỖI 2: Hệ thống chạy được nhưng dữ liệu bị "Kẹt" (Thiếu thông tin)
-- Tại sao cột Phone lại bị NULL trong trường hợp này?
-- Thêm 2 cột ShipperName và Phone để chèn giá trị vào , lỗi này là thiếu dữ liệu của cột và lỗi không chèn đúng cột mà chèn tất cả các cột 
INSERT INTO SHIPPERS (ShipperName , Phone)
VALUES ('Viettel Post' , '0912345678');

SELECT * FROM SHIPPERS;