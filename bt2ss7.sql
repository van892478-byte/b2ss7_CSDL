-- Derived Table là một bảng ảo được tạo ra tạm thời từ kết quả của một câu lệnh truy vấn con (Subquery) nằm bên trong mệnh đề FROM.

-- Tại sao SQL bắt buộc gắt gao
-- Vì nguyên tắc của SQL là mọi bảng đều phải có tên. Nếu không đặt tên cho bảng ảo này, hệ thống sẽ không biết gọi tên nó là gì để tham chiếu, trích xuất hay kết nối (JOIN) dữ liệu, dẫn đến lỗi xung đột không thể thực thi.
SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_students; 