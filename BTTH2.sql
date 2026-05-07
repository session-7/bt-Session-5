/* BÀI TẬP: KẾT HỢP TRUY VẤN LỒNG (SUBQUERY) VÀ HÀM TỔNG HỢP
   Công cụ: MySQL
*/

-- 0. Khởi tạo dữ liệu mẫu
CREATE DATABASE IF NOT EXISTS SchoolDB;
USE SchoolDB;

CREATE TABLE IF NOT EXISTS Students (
    ID INT PRIMARY KEY,
    Name VARCHAR(100),
    ClassId VARCHAR(10),
    Score FLOAT
);

-- Làm sạch và chèn dữ liệu theo mô tả
TRUNCATE TABLE Students;
INSERT INTO Students (ID, Name, ClassId, Score) VALUES
(1, 'Nguyen Van A', 'A1', 8),
(2, 'Tran Thi B', 'A1', 9),
(3, 'Le Van C', 'A2', 5),
(4, 'Pham Thi D', 'A2', 6),
(5, 'Hoang Van E', 'A3', 10);


-- ==========================================================
-- BƯỚC 1: Lọc bằng WHERE (Scalar Subquery)
-- Tìm các học viên có điểm số cao hơn điểm trung bình toàn trường (7.6).
-- ==========================================================
SELECT Name, Score
FROM Students
WHERE Score > (SELECT AVG(Score) FROM Students);


-- ==========================================================
-- BƯỚC 2: Lọc bằng HAVING (Kết hợp Group By và Subquery)
-- Tìm các lớp có điểm TB cao hơn 120% điểm TB toàn trường (9.12).
-- ==========================================================
SELECT 
    ClassId, 
    AVG(Score) AS AverageScore
FROM Students
GROUP BY ClassId
HAVING AVG(Score) > (SELECT AVG(Score) * 1.2 FROM Students);


/* GIẢI THÍCH LÝ THUYẾT:
   
   1. Tại sao Bước 1 dùng WHERE?
      - Vì ta đang so sánh điểm của TỪNG học viên (dòng dữ liệu độc lập) 
        với một con số cụ thể (trung bình tổng).
        
   2. Tại sao Bước 2 dùng HAVING?
      - Vì yêu cầu là lọc LỚP (nhóm dữ liệu). Ta không thể biết điểm trung bình 
        của lớp đó là bao nhiêu cho đến khi máy thực hiện xong lệnh GROUP BY. 
      - HAVING đóng vai trò như một "bộ lọc sau cùng" cho các kết quả đã được nhóm lại.
      
   3. Logic tính toán:
      - AVG(Score) toàn trường = (8+9+5+6+10) / 5 = 7.6
      - Mức chuẩn 120% = 7.6 * 1.2 = 9.12
      - Lớp A1: (8+9)/2 = 8.5 (Loại)
      - Lớp A2: (5+6)/2 = 5.5 (Loại)
      - Lớp A3: 10/1 = 10 (Thỏa mãn > 9.12) -> Kết quả hiển thị A3.
*/