

use session3;

drop Table if exists shippers;

create Table SHIPPERS (
	ShipperID INT PRIMARY KEY AUTO_INCREMENT,
	ShipperName VARCHAR(255),
    Phone VARCHAR(20)
    );
    
    INSERT INTO SHIPPERS (ShipperName, Phone)
    VALUES ('Giao hàng nhanh', '0901234567'); -- thiếu dấu nháy sau gia hàng nhanh đã bổ sung 
    
    INSERT INTO SHIPPERS (ShipperName)		  -- chỗ này thiếu vị trí giá trị nên gây lỗi thứ 2 
    VALUES ('Viettel Post');
    
    SELECT * FROM SHIPPERS;
    
	-- Lỗi 1 (Cú pháp): Thiếu dấu nháy đơn kết thúc chuỗi 'Giao Hàng Nhanh', khiến SQL không hiểu lệnh và báo Syntax Error.
    -- Lỗi 2 (Logic): Câu lệnh ban đầu không cung cấp giá trị cho cột Phone, dẫn đến dữ liệu bị NULL (trống).Cần chỉ định rõ danh sách cột (ShipperName, Phone) để đảm bảo tính đầy đủ của nghiệp vụ.