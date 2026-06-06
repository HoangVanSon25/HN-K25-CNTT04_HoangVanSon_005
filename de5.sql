CREATE DATABASE HeThongQuanLyKhoHang;
USE HeThongQuanLyKhoHang;

CREATE TABLE products (
    product_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL,
    sku_code VARCHAR(100) NOT NULL UNIQUE,
    category VARCHAR(100) NOT NULL,
    manufacture_date DATE
);

-- 3. bảng employees
CREATE TABLE employees (
    employee_id INT NOT NULL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    role VARCHAR(100) NOT NULL,
    phone_number VARCHAR(20) NOT NULL UNIQUE,
    performance_score DECIMAL(2,1) CHECK (performance_score >= 0.0 AND performance_score <= 5.0) DEFAULT 5.0
);

-- 4. bảng stock_orders 
CREATE TABLE stock_orders (
    order_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    product_id INT,
    employee_id INT,
    order_time DATETIME NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    status VARCHAR(50) CHECK (status IN ('Pending', 'Completed', 'Cancelled')),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

-- 5. bảng order_details
CREATE TABLE order_details (
    detail_id INT NOT NULL PRIMARY KEY,
    order_id INT,
    storage_zone VARCHAR(100) NOT NULL,
    condition_check VARCHAR(255) NOT NULL,
    handling_method TEXT,
    detail_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES stock_orders(order_id)
);

-- 6. Tạo bảng transaction_logs (Nhật ký xử lý)
CREATE TABLE transaction_logs (
    log_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    detail_id INT,
    employee_id INT,
    log_time DATETIME NOT NULL,
    note TEXT,
	FOREIGN KEY (detail_id) REFERENCES order_details(detail_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

-- 1. dữ liệu bảng products
INSERT INTO products (product_id, product_name, sku_code, category, manufacture_date) VALUES
(1, 'Laptop Dell XPS', 'DELL01', 'Điện tử', '2023-12-03'),
(2, 'Bàn phím cơ', 'KEY02', 'Phụ kiện', '1996-11-25'),
(3, 'Chuột Logitech', 'LOG03', 'Phụ kiện', '2001-07-08'),
(4, 'Màn hình LG 27 inch', 'LG04', 'Điện tử', '1998-01-19'),
(5, 'Tai nghe Sony', 'SONY05', 'Âm thanh', '2000-09-30');

-- 2. dữ liệu bảng employees
INSERT INTO employees (employee_id, full_name, role, phone_number, performance_score) VALUES
(1, 'Nguyễn Văn Hải', 'Chủ kho', '0931112223', 4.8),
(2, 'Trần Thu Hà', 'Thủ kho', '0932223334', 5.0),
(3, 'Lê Quốc Tuấn', 'Tài xế', '0933334445', 4.6),
(4, 'Phạm Minh Châu', 'Kiểm kê', '0934445556', 4.9),
(5, 'Hoàng Gia Bảo', 'Thủ kho', '0935556667', 4.7);

-- 3. dữ liệu bảng stock_orders
INSERT INTO stock_orders (order_id, product_id, employee_id, order_time, quantity, status) VALUES
(7001, 1, 1, '2024-05-20 08:00:00', 200, 'Pending'),
(7002, 2, 2, '2024-05-20 09:30:00', 250, 'Completed'),
(7003, 3, 3, '2024-05-20 10:15:00', 300, 'Pending'),
(7004, 4, 5, '2024-05-21 07:00:00', 350, 'Completed'),
(7005, 5, 4, '2024-05-21 08:45:00', 220, 'Cancelled');

-- 4. dữ liệu bảng order_details
INSERT INTO order_details (detail_id, order_id, storage_zone, condition_check, handling_method, detail_date) VALUES
(8001, 7002, 'Khu A1', 'Bao bì nguyên vẹn', 'Nhập kho', '2024-05-20 10:00:00'),
(8002, 7004, 'Khu B2', 'Thùng móp nhẹ', 'Kiểm tra kỹ + Nhập', '2024-05-21 08:00:00'),
(8003, 7001, 'Khu C1', 'Đang tháo dỡ', 'Phân loại', '2024-05-20 09:00:00'),
(8004, 7003, 'Khu A2', 'Chờ xe nâng', 'Sắp xếp pallet', '2024-05-20 11:00:00'),
(8005, 7005, 'Khu D1', 'Sai mã hàng', 'Trả về NCC', '2024-05-21 09:00:00');

-- 5. dữ liệu bảng transaction_logs
INSERT INTO transaction_logs (log_id, detail_id, employee_id, log_time, note) VALUES
(1, 8003, 1, '2024-05-20 09:05:00', 'Bắt đầu dỡ hàng'),
(2, 8001, 2, '2024-05-20 10:05:00', 'Hoàn tất nhập kho'),
(3, 8004, 3, '2024-05-20 11:10:00', 'Đang vận chuyển nội bộ'),
(4, 8002, 5, '2024-05-21 08:10:00', 'Chờ phê duyệt ngoại lệ'),
(5, 8005, 4, '2024-05-21 09:05:00', 'Hủy do sai mã');


-- câu 2 update & delete
INSERT INTO stock_orders (order_id, product_id, employee_id, order_time, quantity, status) VALUES
(7007, 1, 1, '1991-05-20 08:00:00', 200, 'Completed');

UPDATE stock_orders 
SET quantity = quantity + quantity * 0.1
WHERE status = 'Completed' AND year(order_time) < 2000;

SELECT * FROM stock_orders;

-- xóa bản ghi
INSERT INTO transaction_logs (log_id, detail_id, employee_id, log_time, note) VALUES
(6, 8003, 1, '2024-05-19 09:05:00', 'Bắt đầu dỡ hàng');
DELETE FROM transaction_logs 
WHERE log_time < '2024-05-20 00:00:00';
SELECT * FROM transaction_logs;

-- phần 3 truy vấn cơ bản
-- Câu 1 
SELECT full_name, role , performance_score 
FROM employees
WHERE performance_score > 4.7 or role = 'Thủ kho';

-- câu 2
SELECT product_name, sku_code 
FROM products
WHERE(manufacture_date BETWEEN '1998-01-01' AND '2001-12-31') AND  sku_code LIKE 'L%';

-- câu 3
SELECT order_id, order_time, quantity
FROM stock_orders
ORDER BY quantity DESC
LIMIT 2
OFFSET 2;

-- phần 4
SELECT product_name, full_name, role, quantity, order_time
FROM stock_orders s
JOIN employees e on s.employee_id = e.employee_id
JOIN products p on s.product_id = p.product_id;

-- câu 2
SELECT full_name, quantity
FROM stock_orders s
JOIN employees e on s.employee_id = e.employee_id
WHERE status = 'Completed' and quantity > 500;

-- câu 3
SELECT employee_id, full_name, performance_score
FROM employees
WHERE performance_score = (SELECT max(performance_score) FROM employees);

-- Phần 5
-- câu 1
CREATE INDEX index_stock_orders on stock_orders(status, quantity);

-- câu 2
CREATE VIEW v_information AS
	SELECT full_name, count(order_id), sum(quantity)
    FROM stock_orders s
	JOIN employees e on s.employee_id = e.employee_id
    WHERE status <> 'Cancelled'
    GROUP BY full_name;
    
SELECT * FROM v_information;

-- Phần 6 
DELIMITER //
CREATE TRIGGER trg_stock_orders
AFTER UPDATE on stock_orders  
FOR EACH ROW
begin
	DECLARE v_detail_id INT;
	if new.status = 'Completed' then 
		SELECT detail_id INTO v_detail_id
        FROM order_details
        WHERE order_id = NEW.order_id;
		INSERT INTO transaction_logs (detail_id, employee_id, log_time, note) 
        VALUES(v_detail_id,NEW.employee_id , now(), 'Order completed');
	end if;
end //
DELIMITER ;

-- câu 2
DELIMITER //
CREATE TRIGGER trig_stock_orders_af
AFTER UPDATE on stock_orders
FOR EACH ROW
begin 
	if new.status = 'Completed' then 
    UPDATE employees
    SET performance_score = performance_score + 0.1
    WHERE employee_id = new.employee_id and performance_score < 5.0;
    end if;
end //
DELIMITER ;

-- phan 7
-- câu 1
DELIMITER //
CREATE PROCEDURE sp_AssessEmployeeProductivity(
    IN p_employee_id INT,
    OUT p_result_message VARCHAR(50)
)
begin
    DECLARE total_completed_qty INT DEFAULT 0;
    SELECT COALESCE(sum(quantity), 0)
    INTO total_completed_qty
    FROM stock_orders
    WHERE employee_id = p_employee_id 
      AND status = 'Completed';
      
    if total_completed_qty > 1000 then
        set p_result_message = 'High productivity';
    elseif total_completed_qty = 1000 then
        set p_result_message = 'Target met';
    else
        set p_result_message = 'Normal';
    end if;
END //
DELIMITER ;

set @mess = '';
call sp_AssessEmployeeProductivity(1, @mess );
select @mess


-- cau 2

DELIMITER //
CREATE PROCEDURE sp_ReassigOrderEmployee(
    IN p_order_id INT,
    IN p_new_employee_id INT
)
BEGIN
    DECLARE sql_error INT DEFAULT FALSE;
    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION SET sql_error = TRUE;
    DECLARE v_detail_id INT;
    START TRANSACTION;

    SELECT detail_id INTO v_detail_id 
    FROM order_details 
    WHERE order_id = p_order_id 
    LIMIT 1;
    UPDATE stock_orders
    SET employee_id = p_new_employee_id
    WHERE order_id = p_order_id;
    
    INSERT INTO transaction_logs (detail_id, employee_id, log_time, note)
    VALUES (v_detail_id, p_new_employee_id, NOW(), 'Employee reassigned');

    IF sql_error THEN
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Thao tác thất bại!';
    ELSE
        COMMIT;
    END IF;
END //
DELIMITER ;

call sp_ReassigOrderEmployee(7002, 5);

