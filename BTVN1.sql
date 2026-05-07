
/* 1. Bản chất toán học của toán tử "=":
      - Trong SQL, toán tử "=" là toán tử so sánh đơn định (Scalar Comparison). 
      - Nó yêu cầu vế phải chỉ được phép trả về duy nhất MỘT giá trị đơn lẻ (Scalar Value).
      
   2. Tại sao hệ thống bị sập?
      - Ban đầu, ông A chỉ có 1 khóa học, nên Subquery trả về 1 giá trị. Phép toán 
        [price = 500.000] (ví dụ) hoàn toàn hợp lệ.
      - Khi ông A mở thêm 2 khóa học với giá khác nhau, Subquery lúc này trả về 
        một TẬP HỢP các giá trị (ví dụ: 500.000, 700.000, 1.000.000).
      - SQL Engine không thể so sánh bằng "=" giữa một giá trị đơn lẻ với một 
        DANH SÁCH giá trị. Điều này vi phạm quy tắc toán học của SQL, dẫn đến 
        lỗi "Subquery returns more than 1 row".
*/

/* GIẢI PHÁP: 
   - Thay thế toán tử đơn định "=" bằng toán tử tập hợp "IN".
   - Toán tử IN cho phép vế trái so sánh với bất kỳ giá trị nào xuất hiện trong 
     danh sách kết quả của Subquery.
*/

-- Câu lệnh SQL đã được vá lỗi:
SELECT 
    title, 
    price
FROM 
    Courses
WHERE 
    -- Sử dụng IN để chấp nhận tập hợp nhiều mức giá từ giảng viên instructor_id = 5
    price IN (
        SELECT price 
        FROM Courses 
        WHERE instructor_id = 5
    );

/*
   - Một cách tiếp cận khác là sử dụng toán tử "ANY": [price = ANY (SELECT...)] 
     tuy nhiên sử dụng "IN" là cách viết phổ biến, sạch sẽ và dễ hiểu nhất.
   - Luôn sử dụng IN thay cho "=" khi Subquery có tiềm năng trả về nhiều dòng 
     để đảm bảo tính bền vững (Sustainability) cho mã nguồn.
*/

