
/* TẠI SAO NOT IN (1, 2, NULL) LẠI KHIẾN HỆ THỐNG SỤP ĐỔ?
   
   1. Phân tách biểu thức: 
      Biểu thức [id NOT IN (1, 2, NULL)] về bản chất toán học tương đương với:
      (id <> 1) AND (id <> 2) AND (id <> NULL)

   2. Quy tắc so sánh với NULL: 
      Trong SQL, bất kỳ phép so sánh nào với NULL (ví dụ: id <> NULL) đều không trả về 
      TRUE hay FALSE, mà trả về giá trị thứ ba gọi là UNKNOWN.

   3. Logic của toán tử AND: 
      Một chuỗi các phép toán AND chỉ trả về TRUE nếu TẤT CẢ các thành phần đều là TRUE. 
      Nếu có dù chỉ một thành phần là UNKNOWN, kết quả cuối cùng của cả mệnh đề WHERE 
      sẽ là UNKNOWN hoặc FALSE. 
      
   => Vì vậy, không có bất kỳ dòng nào trong bảng Courses có thể thỏa mãn điều kiện để 
      được SELECT, dẫn đến kết quả trả về là một tập hợp rỗng (0 dòng dữ liệu).
*/

/* ĐỂ CODE SỐNG SÓT QUA CÁC ĐỢT RÁC DỮ LIỆU NULL:
   
   - Giải pháp 1 (Vá Subquery): Ta phải chủ động loại bỏ các giá trị NULL ngay trong 
     truy vấn con bằng mệnh đề [IS NOT NULL]. Điều này đảm bảo danh sách trả về 
     cho NOT IN chỉ chứa các ID hợp lệ.
   
   - Giải pháp 2 (Sử dụng NOT EXISTS): Đây là cách tiếp cận an toàn tuyệt đối vì 
     NOT EXISTS sử dụng logic kiểm tra sự tồn tại (Existential Quantifier), nó 
     không bị ảnh hưởng bởi giá trị NULL trong bảng phụ.
*/

-- CÁCH 1: Vá lỗi mệnh đề bên trong Subquery (Sử dụng IS NOT NULL)
SELECT * FROM Courses
WHERE id NOT IN (
    SELECT course_id 
    FROM Enrollments 
    WHERE course_id IS NOT NULL -- Khóa chặt bẫy NULL tại đây
);

-- CÁCH 2: Giải pháp an toàn tuyệt đối (Sử dụng NOT EXISTS)
-- Tech Lead khuyến khích dùng cách này để tránh mọi rủi ro về logic toán học.
SELECT c.*
FROM Courses c
WHERE NOT EXISTS (
    SELECT 1 
    FROM Enrollments e 
    WHERE e.course_id = c.id
);


/*
   - Đối với chiến dịch Black Friday, việc dùng NOT EXISTS không chỉ an toàn về mặt 
     logic mà còn tối ưu về hiệu năng (Performance) khi bảng Enrollments có dữ liệu lớn.
   - Kết quả: Marketing sẽ nhận được đúng danh sách các khóa học chưa có ai đăng ký 
     để thực hiện set giá 0 đồng.
*/

