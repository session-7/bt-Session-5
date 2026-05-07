
/* TẠI SAO BẠN B (NOT EXISTS) CHIẾN THẮNG TRÊN 5 TRIỆU USERS?
   
   1. Cơ chế 'Short-circuit' (Dừng sớm):
      - Khi sử dụng EXISTS, SQL Engine không cần quét hết toàn bộ bảng Payments để tính toán. 
      - Ngay khi tìm thấy DÒNG ĐẦU TIÊN thỏa mãn điều kiện, nó sẽ dừng lại ngay lập tức 
        và trả về TRUE. Đối với NOT EXISTS, nó chỉ cần xác nhận "không có bất kỳ dòng nào" 
        là đạt yêu cầu. Việc dừng sớm này giúp tiết kiệm tài nguyên CPU và RAM cực lớn.

   2. Xử lý tập hợp (Set vs Row):
      - NOT IN yêu cầu Database phải xây dựng một danh sách toàn bộ ID từ bảng Payments 
        (có thể lên tới hàng triệu bản ghi) rồi mới tiến hành so sánh. Nếu trong danh sách 
        này có dù chỉ 1 giá trị NULL, NOT IN sẽ trả về kết quả rỗng (như đã phân tích ở bài trước).
      - NOT EXISTS làm việc theo cơ chế kiểm tra sự tồn tại (Boolean) cho từng dòng, 
        giúp tránh được các vấn đề về NULL và tận dụng Index cực kỳ hiệu quả.

   => Với 5 triệu users, NOT EXISTS là lựa chọn bắt buộc để đảm bảo hệ thống không bị "nghẽn cổ chai".
*/

/* Yêu cầu nghiệp vụ:
   - Lấy danh sách Email từ bảng Students.
   - Loại trừ những người đã thanh toán trong năm 2024.
*/

SELECT 
    s.email
FROM 
    Students s
WHERE 
    NOT EXISTS (
        -- Truy vấn lồng tương quan (Correlated Subquery)
        SELECT 1 
        FROM Payments p 
        WHERE p.student_id = s.id 
          AND YEAR(p.payment_date) = 2024
    );


/*
   - Kỹ thuật Correlated Subquery: Câu lệnh SELECT 1 bên trong không thực sự lấy dữ liệu, 
     nó chỉ đóng vai trò kiểm tra "Có hay Không" sự tồn tại của quan hệ p.student_id = s.id.
   - Hiệu năng tối ưu: Để câu lệnh này chạy nhanh nhất, bảng Payments cần được 
     đánh Index trên cột [student_id] và [payment_date].
*/

