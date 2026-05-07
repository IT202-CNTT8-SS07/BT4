SELECT c.*
FROM Courses c
WHERE NOT EXISTS (
    SELECT 1 
    FROM Enrollments e 
    WHERE e.course_id = c.id
);

-- 	Vá Subquery: Bổ sung điều kiện lọc bỏ các giá trị không xác định ngay trong câu lệnh con bằng mệnh đề WHERE [column] IS NOT NULL.
-- Thay đổi chiến thuật: Sử dụng NOT EXISTS thay vì NOT IN. NOT EXISTS hoạt động dựa trên logic kiểm tra sự tồn tại (có dòng nào khớp hay không), nó không bị ảnh hưởng bởi giá trị NULL của dữ liệu bên trong.