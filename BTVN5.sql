
/* TÁC DỤNG CỦA SCALAR SUBQUERY TRONG MỆNH ĐỀ SELECT:
   
   1. Khái niệm: Scalar Subquery là một truy vấn con lồng bên trong câu lệnh SELECT, 
      nó luôn luôn trả về duy nhất một giá trị đơn (một ô dữ liệu duy nhất).
      
   2. Tại sao nó giải quyết được bài toán này?
      - Nếu dùng GROUP BY: SQL sẽ gộp nhiều dòng lại thành một nhóm, làm mất đi 
        tên từng khóa học (title).
      - Nếu đặt Subquery vào SELECT: SQL sẽ thực hiện câu lệnh SELECT bên ngoài để 
        lấy ra chi tiết từng khóa học, đồng thời tại mỗi dòng, nó sẽ "chạy nhờ" 
        truy vấn con để lấy giá trung bình của TOÀN BỘ bảng.
      - Kết quả: Ta có thể lấy dữ liệu ở hai cấp độ khác nhau (Cấp độ dòng chi tiết 
        và Cấp độ tổng quan toàn sàn) để thực hiện phép trừ trực tiếp.
*/

/* Yêu cầu xuất ra 3 cột:
   1. title: Tên khóa học.
   2. price: Giá của khóa học đó.
   3. Price_Difference: price - AVG(toàn sàn).
*/

SELECT 
    title, 
    price,
    -- Tính toán mức chênh lệch bằng cách sử dụng Scalar Subquery
    (price - (SELECT AVG(price) FROM Courses)) AS Price_Difference
FROM 
    Courses;


/*
   - Cách tiếp cận này rất linh hoạt khi bạn cần so sánh một giá trị cụ thể với 
     một con số thống kê chung của hệ thống mà không muốn làm xáo trộn cấu trúc 
     của bảng dữ liệu chính.
   - Lưu ý về hiệu năng: Với các bảng dữ liệu cực lớn (hàng triệu dòng), việc dùng 
     Subquery trong SELECT có thể làm chậm truy vấn. Tuy nhiên, với các báo cáo 
     cho Giám đốc ở quy mô vừa phải, đây là giải pháp sạch sẽ và chuẩn mực nhất.
*/

