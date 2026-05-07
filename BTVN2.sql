
/* 1. Derived Table (Bảng dẫn xuất) là gì?
      - Derived Table là một bảng ảo được tạo ra từ kết quả của một câu lệnh SELECT 
        nằm bên trong mệnh đề FROM của một câu truy vấn khác.
      - Nó không tồn tại vật lý trong Database mà chỉ được tạo ra tạm thời trong 
        quá trình thực thi câu lệnh lồng (Subquery).

   2. Tại sao chuẩn SQL bắt buộc phải có Alias (Bí danh)?
      - Tính định danh: Khi bạn SELECT từ một Subquery, SQL Engine cần một cái tên 
        để đại diện cho tập kết quả đó, giúp nó có thể tham chiếu đến các cột bên trong.
      - Tránh xung đột: Trong các câu lệnh phức tạp hơn (như JOIN nhiều Subquery), 
        việc thiếu Alias sẽ khiến Database không thể phân biệt được cột này thuộc 
        về bảng dẫn xuất nào.
      - Quy định của MySQL: MySQL có quy tắc rất khắt khe là mọi bảng xuất hiện trong 
        mệnh đề FROM đều phải có tên (Alias) để đảm bảo cấu trúc truy vấn luôn rõ ràng.
*/

/* GIẢI PHÁP: 
   Ta chỉ cần thêm một bí danh (ví dụ: 'AS VIP_Students') vào ngay sau dấu đóng 
   ngoặc của Subquery để "đặt tên" cho bảng dẫn xuất đó.
*/

-- Câu lệnh SQL đã được chuẩn hóa cú pháp:
SELECT 
    SUM(total_spent) AS Grand_Total_Revenue
FROM (
    SELECT 
        student_id, 
        SUM(amount) AS total_spent
    FROM 
        Payments
    GROUP BY 
        student_id
    HAVING 
        SUM(amount) > 10000000
) AS VIP_Students; -- 'VIP_Students' chính là Alias bắt buộc phải có
/*
   - Sau khi thêm Alias, lỗi "Every derived table must have its own alias" sẽ biến mất.
   - Kết quả trả về sẽ là tổng số tiền thu được từ tất cả các học viên thỏa mãn 
     điều kiện chi tiêu trên 10.000.000đ.
   - Việc đặt tên Alias nên có ý nghĩa để giúp code dễ đọc và bảo trì hơn.
*/

