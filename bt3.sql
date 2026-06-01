USE md2;

-- Bước 1: Thiết lập cấu trúc Trigger khống chế quy định kiểm tra dữ liệu đầu vào khi thêm mới vật tư
DELIMITER //

CREATE TRIGGER trg_validate_item_insertion  
BEFORE INSERT ON items
FOR EACH ROW
BEGIN
    -- Bộ lọc kiểm tra tính logic của số lượng tồn kho đầu vào
    IF NEW.current_stock < 0 THEN 
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Hệ thống từ chối: Không thể tạo mới danh mục vật tư khi khối lượng tồn nhỏ hơn 0.';
    END IF;
END //

DELIMITER ;

-- Bước 2: Thử nghiệm tiến trình thêm mới vật tư vi phạm quy định ràng buộc (Lỗi hệ thống khống chế)
INSERT INTO items (item_name, current_stock)
VALUES ('Thiết bị Iphone 20', -10);