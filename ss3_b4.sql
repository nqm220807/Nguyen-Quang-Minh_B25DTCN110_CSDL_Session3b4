CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18,2),
    Status VARCHAR(20), -- 'Completed', 'Canceled', 'Pending'
    IsDeleted TINYINT(1) DEFAULT 0 -- 0: còn dùng, 1: đã xóa mềm
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES
('Nguyen Van A', '2023-01-10', 500000, 'Completed'),
('Khach hang vang lai', '2023-02-15', 1200000, 'Canceled'), -- dữ liệu "rác"
('Tran Thi B', '2023-05-20', 300000, 'Canceled'),
('Le Van C', '2024-01-05', 850000, 'Completed');
-- 3. GIẢI PHÁP 1: HARD DELETE (XÓA THẬT)
-- Xóa toàn bộ đơn bị hủy (KHÔNG KHUYẾN KHÍCH vì mất dữ liệu)
-- DELETE FROM ORDERS
-- WHERE Status = 'Canceled';
-- 4. GIẢI PHÁP 2: SOFT DELETE (Nên Dùng)
-- Đánh dấu các đơn bị hủy là đã xóa mềm
UPDATE ORDERS
SET IsDeleted = 1
WHERE Status = 'Canceled';
-- 5. TRUY VẤN CHO HỆ THỐNG BÁN HÀNG
-- Chỉ lấy đơn hàng còn "sống"
SELECT *
FROM ORDERS
WHERE IsDeleted = 0;
-- 6. TRUY VẤN CHO KẾ TOÁN (KIỂM TOÁN)
-- Vẫn xem được đơn bị hủy
SELECT *
FROM ORDERS
WHERE Status = 'Canceled';
