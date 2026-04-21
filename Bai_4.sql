create database order_management;
use order_management;

create table orders (
	order_id int primary key,
    customer_id int not null,
    reason varchar(50),
    created_at datetime default(current_timestamp())
);

INSERT INTO orders (order_id, customer_id, reason, created_at) VALUES
(101, 1, 'KHACH_HUY', '2026-04-01 10:15:00'),
(102, 2, 'GIAO_THANH_CONG', '2026-04-01 11:20:00'),
(103, 3, 'KHONG_CO_TAI_XE', '2026-04-02 09:00:00'),
(104, 4, 'QUAN_DONG_CUA', '2026-04-02 12:45:00'),
(105, 5, 'BOM_HANG', '2026-04-03 14:30:00'),
(106, 6, 'KHACH_HUY', '2026-04-03 16:10:00'),
(107, 7, 'DANG_GIAO', '2026-04-04 08:00:00'),
(108, 8, 'KHONG_CO_TAI_XE', '2026-04-04 09:25:00'),
(109, 9, 'QUAN_DONG_CUA', '2026-04-05 18:40:00'),
(110, 10,'DA_XAC_NHAN', '2026-04-05 20:00:00');

-- Cách 1: dùng toán tử = kết hợp logic OR

select * from orders where 
	reason = 'KHACH_HUY' or
    reason = 'QUAN_DONG_CUA' or
    reason = 'KHONG_CO_TAI_XE' or
    reason = 'BOM_HANG';

-- Cách 2: dùng toán tử tập hợp IN().
select * from orders where reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');

-- Dùng toán tử = kết hợp OR: Dài, rối nếu nhiều điều kiện. Viết câu dài dễ sai, tối ưu kém, khó sửa.
-- Dùng IN: Ngắn gọn, dễ đọc, Chỉ thêm vào list, tối ưu tốt, dễ sửa.
-- Sử lý backend: Nếu danh sách gặp rỗng => không truy vấn DB => tiết kiệm tài nguyên.
