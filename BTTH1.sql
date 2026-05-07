/* BÀI TẬP: PHÂN LOẠI VÀ XÂY DỰNG CÁC DẠNG TRUY VẤN LỒNG (SUBQUERY)
   Công cụ: MySQL
*/

-- 0. Khởi tạo dữ liệu mẫu
CREATE DATABASE IF NOT EXISTS CompanyDB;
USE CompanyDB;

CREATE TABLE IF NOT EXISTS Departments (
    DeptId INT PRIMARY KEY,
    DeptName VARCHAR(50),
    Rating VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS Employees (
    EmpId INT PRIMARY KEY,
    EmpName VARCHAR(100),
    Phone VARCHAR(15),
    KpiScore INT,
    DeptId INT
);

-- Chèn dữ liệu theo mô tả
TRUNCATE TABLE Departments;
INSERT INTO Departments (DeptId, DeptName, Rating) VALUES
(1, 'Sales', 'Excellent'),
(2, 'HR', 'Good');

TRUNCATE TABLE Employees;
INSERT INTO Employees (EmpId, EmpName, Phone, KpiScore, DeptId) VALUES
(101, 'Nguyễn Văn Tuấn', '0901112233', 85, 1),
(102, 'Trần Mai Phương', '0912223344', 92, 1),
(103, 'Lê Hoàng Phúc', '0923334455', 75, 2),
(104, 'Phạm Hải Yến', '0934445566', 88, 2);


-- ==========================================================
-- BƯỚC 1: Scalar Subquery (Truy vấn con trả về 1 giá trị)
-- Lấy nhân viên có KPI cao hơn mức trung bình (AVG = 85).
-- ==========================================================
SELECT EmpName, KpiScore
FROM Employees
WHERE KpiScore > (SELECT AVG(KpiScore) FROM Employees);


-- ==========================================================
-- BƯỚC 2: Column Subquery (Truy vấn con trả về 1 cột)
-- Lấy danh sách nhân viên thuộc các phòng ban có Rating là 'Excellent'.
-- ==========================================================
SELECT * FROM Employees
WHERE DeptId IN (SELECT DeptId FROM Departments WHERE Rating = 'Excellent');


-- ==========================================================
-- BƯỚC 3: Table Subquery (Truy vấn con đóng vai trò như một bảng tạm)
-- Lấy EmpName và Phone từ một bảng tạm thời được định nghĩa trong FROM.
-- ==========================================================
SELECT * FROM (
    SELECT EmpName, Phone 
    FROM Employees
) AS EmployeeContacts;


/* GHI CHÚ LÝ THUYẾT:
   1. Scalar Subquery: Truy vấn con nằm sau dấu so sánh (>, <, =). Nó chỉ được trả về đúng 1 ô duy nhất.
   2. Column Subquery: Trả về một danh sách (1 cột nhiều dòng). Bắt buộc dùng toán tử IN để kiểm tra xem giá trị có nằm trong danh sách đó không.
   3. Table Subquery (Derived Table): Khi bạn SELECT từ một SELECT khác. 
      - CỰC KỲ QUAN TRỌNG: MySQL bắt buộc bạn phải đặt bí danh (Alias - dùng AS) cho bảng tạm này, nếu không sẽ bị lỗi "Every derived table must have its own alias".
   4. Independent Subquery: Cả 3 ví dụ trên đều là truy vấn độc lập, nghĩa là bạn có thể bôi đen phần trong ngoặc và chạy nó mà không cần phần bên ngoài.
*/