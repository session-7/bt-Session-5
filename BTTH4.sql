/* BÀI TẬP: KHẮC PHỤC LỖI VÀ TỐI ƯU HÓA TRUY VẤN LỒNG (SUBQUERY)
   Mục tiêu: Xử lý NULL, sửa lỗi Alias và chuyển đổi sang JOIN.
*/

-- 0. Khởi tạo dữ liệu mẫu
CREATE DATABASE IF NOT EXISTS ShopDB;
USE ShopDB;

CREATE TABLE IF NOT EXISTS Customers (
    ID INT PRIMARY KEY,
    Name VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS Orders (
    ID INT PRIMARY KEY,
    TotalAmount INT,
    CustomerId INT
);

-- Chèn dữ liệu theo mô tả
TRUNCATE TABLE Customers;
INSERT INTO Customers (ID, Name) VALUES 
(1, 'Nguyen Van Minh'), 
(2, 'Tran Thi Ha');

TRUNCATE TABLE Orders;
INSERT INTO Orders (ID, TotalAmount, CustomerId) VALUES 
(101, 500, 1), 
(102, 300, 1), 
(103, 200, NULL);


-- ==========================================================
-- BƯỚC 1: Xử lý Null & Test độc lập
-- Truy vấn con lấy CustomerId hợp lệ (không bao gồm đơn vãng lai).
-- ==========================================================
SELECT CustomerId 
FROM Orders 
WHERE CustomerId IS NOT NULL;


-- ==========================================================
-- BƯỚC 2: Sửa lỗi thiếu Alias cho bảng trung gian
-- Lỗi cũ: Hệ thống không biết gọi tên bảng tạm là gì.
-- Cách sửa: Thêm "AS SummaryTable" (hoặc tên bất kỳ) ở cuối.
-- ==========================================================
SELECT * FROM (
    SELECT CustomerId, SUM(TotalAmount) AS Total 
    FROM Orders 
    WHERE CustomerId IS NOT NULL 
    GROUP BY CustomerId
) AS SummaryTable; 


-- ==========================================================
-- BƯỚC 3: Tối ưu hóa (Chuyển Subquery sang JOIN)
-- Thay vì lồng nhau phức tạp, dùng INNER JOIN để lấy dữ liệu trực tiếp.
-- Hiệu suất sẽ tốt hơn khi dữ liệu lớn.
-- ==========================================================
SELECT 
    c.Name, 
    o.TotalAmount
FROM Customers AS c
INNER JOIN Orders AS o ON c.ID = o.CustomerId;


/* GHI CHÚ QUAN TRỌNG:
   
   1. Tại sao cần IS NOT NULL? 
      Trong SQL, các phép so sánh với NULL thường trả về kết quả không xác định (Unknown). 
      Loại bỏ NULL giúp Subquery trả về danh sách "sạch", tránh lỗi logic khi dùng IN hoặc NOT IN.

   2. Lỗi thiếu Alias (Bước 2): 
      Trong MySQL, mọi bảng dẫn xuất (derived table) bắt buộc phải có tên định danh riêng. 
      Đây là lỗi kinh điển của người mới học.

   3. Tại sao JOIN tối ưu hơn? 
      Truy vấn lồng đôi khi khiến máy phải chạy câu lệnh con nhiều lần (tùy loại subquery). 
      JOIN cho phép bộ tối ưu hóa của Database (Optimizer) tìm ra đường đi ngắn nhất để kết nối các bản ghi.
*/