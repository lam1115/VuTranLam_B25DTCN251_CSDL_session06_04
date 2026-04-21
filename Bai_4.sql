create database Standard_hotel;
use Standard_hotel;

create table orders (
	order_id int primary key,
    hotel_id int,
    status varchar(255),
    total_price decimal(12,2)
);

INSERT INTO orders (order_id, hotel_id, status, total_price) VALUES
(1, 1, 'COMPLETED', 4000000),
(2, 1, 'COMPLETED', 3500000),
(3, 1, 'COMPLETED', 3200000),
(4, 1, 'COMPLETED', 3800000),
(5, 1, 'COMPLETED', 4000000),

(6, 2, 'COMPLETED', 5000000),
(7, 2, 'COMPLETED', 4500000),

(8, 3, 'COMPLETED', 1000000),
(9, 3, 'COMPLETED', 1200000),
(10, 3, 'COMPLETED', 1500000),
(11, 3, 'COMPLETED', 900000),
(12, 3, 'COMPLETED', 1800000),

(13, 4, 'FAILED', 5000000),
(14, 4, 'CANCELLED', 6000000),
(15, 4, 'COMPLETED', 3500000);

-- Hướng 1: Lọc trễ (Bad Practice)
-- DB sẽ phải đọc tất cả hàng trong bảng orders bao gồm các trạng thái (COMPLETED, FAILED, CANCELLED, ...)
-- GROUP BY sẽ nhóm các khách sạn có cùng id vào 1 nhóm => trong group có cả đơn lỗi lẫn đơn hủy.
-- Khi đếm số đơn trong group DB phải duyệt từng hàng rồi kiểm tra điều kiện => đếm số đơn
-- Khi tính toán xong thì HAVING mới áp dụng => giữ lại group thỏa mãn vã loại bỏ không thỏa mãn.
-- Nếu có khoảng 10 triệu bản ghi mà có đến 80% là FAILED, CANCELLED thì phải sử lí 10 triệu hàng trong khi chỉ cần 2 triệu hàng => áp lực lên CPU.

SELECT hotel_id
FROM orders
GROUP BY hotel_id
HAVING 
    SUM(CASE WHEN status = 'COMPLETED' THEN 1 ELSE 0 END) >= 5 AND 
    AVG(CASE WHEN status = 'COMPLETED' THEN total_price END) > 3000000;
    
-- Hướng 2: Lọc sớm (Clean Code)
-- Áp dụng WHERE sớm thì DB sẽ không phải quét toàn bộ bảng, chỉ đọc các hàng có status = 'COMPLETED'
-- GROUP BY nhóm các khách sạn có cùng id nhưng sẽ không có các đơn lỗi hay bị hủy
-- Không cần phải dùng SUM và CASE để đếm status = 'COMPLETED' nữa mà chỉ cần dùng COUNT
-- Tường tự hàm AVG cũng không cần thêm CASE để lọc trạng thái đơn hàng nữa.

SELECT hotel_id
FROM orders
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING COUNT(*) >= 5 AND AVG(total_price) > 3000000;