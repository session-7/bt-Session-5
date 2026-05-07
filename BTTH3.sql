/* BÀI TẬP: XÂY DỰNG VÀ TỐI ƯU HÓA TRUY VẤN LỒNG NHIỀU CẤP
   Yêu cầu: Tìm nhân viên thuộc khu vực 'Miền Bắc' thông qua 3 bảng.
*/

-- 0. Khởi tạo dữ liệu mẫu
CREATE DATABASE IF NOT EXISTS RetailDB;
USE RetailDB;

CREATE TABLE Regions (
    ID INT PRIMARY KEY,
    RegionName VARCHAR(50)
);

CREATE TABLE Stores (
    ID INT PRIMARY KEY,
    StoreName VARCHAR(100),
    RegionId INT
);

CREATE TABLE Staffs (
    ID INT PRIMARY KEY,
    Name VARCHAR(100),
    StoreId INT
);

-- Chèn dữ liệu theo mô tả bài tập
INSERT INTO Regions (ID, RegionName) VALUES (1, 'Miền Bắc'), (2, 'Miền Nam');
INSERT INTO Stores (ID, StoreName, RegionId) VALUES (101, 'CH Hà Nội', 1), (102, 'CH HCM', 2);
INSERT INTO Staffs (ID, Name, StoreId) VALUES (1001, 'Nguyen Van A', 101), (1002, 'Tran Thi B', 101), (1003, 'Le Van C', 102);


-- ==========================================================
-- BƯỚC 1, 2 & 3: TRUY VẤN LỒNG 3 CẤP (HOÀN THIỆN)
-- ==========================================================

SELECT s.Name
FROM Staffs AS s
WHERE s.StoreId IN (
    -- Cấp 2: Lấy danh sách các cửa hàng thuộc các khu vực tìm thấy
    SELECT st.ID
    FROM Stores AS st
    WHERE st.RegionId IN (
        -- Cấp 3: Lấy ID của khu vực 'Miền Bắc'
        SELECT r.ID
        FROM Regions AS r
        WHERE r.RegionName = 'Miền Bắc'
    )
);


/* PHÂN TÍCH QUY TRÌNH "TỪ TRONG RA NGOÀI":
   
   1. Truy vấn cấp 3 (Trong cùng): 
      Tìm trong bảng Regions xem ông 'Miền Bắc' có ID là bao nhiêu. Kết quả trả về: {1}.
      
   2. Truy vấn cấp 2 (Trung gian): 
      Tìm trong bảng Stores xem những cửa hàng nào có RegionId nằm trong danh sách {1}.
      Kết quả trả về: {101} (Cửa hàng Hà Nội).
      
   3. Truy vấn cấp 1 (Ngoài cùng): 
      Tìm trong bảng Staffs xem những nhân viên nào có StoreId nằm trong danh sách {101}.
      Kết quả cuối cùng: 'Nguyen Van A' và 'Tran Thi B'.

   LƯU Ý VỀ TRÌNH BÀY:
   - Các dấu ngoặc đóng được đặt thẳng hàng với từ khóa chứa dấu ngoặc mở tương ứng.
   - Sử dụng Alias (s, st, r) giúp câu lệnh tường minh, tránh nhầm lẫn cột ID của các bảng.
*/


/*
Ví dụ dùng JOIN:

SELECT s.Name 
FROM Staffs s
JOIN Stores st ON s.StoreId = st.ID
JOIN Regions r ON st.RegionId = r.ID
WHERE r.RegionName = 'Miền Bắc';

*/

