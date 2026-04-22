-- Derived Table (Bảng dẫn xuất) là một bảng ảo được tạo ra từ kết quả của một câu lệnh SELECT nằm bên trong mệnh đề FROM.

-- Mất tham chiếu: Các mệnh đề bên ngoài (như SELECT ở tầng 1) sẽ không biết phải trỏ vào đâu để lấy cột total_spent.
-- Tránh xung đột: Trong các câu lệnh phức tạp có nhiều phép JOIN, Alias giúp phân biệt các cột trùng tên giữa bảng thực và bảng dẫn xuất.

SELECT SUM(total_spent) 
FROM (
    SELECT student_id, SUM(amount) as total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS VIP_Students;