/* Bài 3
 - Phân tích: 
	+ Input quét bảng CUSTOMERS, output trả ra FullName và Email
    + Việc sử dụng SELECT * là sai lầm vì nó sẽ quét tất cả các cột gây:
		Chậm hệ thống
        Lộ bảo mật thông tin
 - Thiết kế giải pháp: Trình bày logic lọc dữ liệu:
	+ Khách hàng ở Hà Nội: N'Hà Nội'
    + Đã không mua hàng hơn 6 tháng (tính từ 01/04/2026 về trước): từ 01/10/2025
    + Có email: Email NOT NULL
    + Tài khoản vẫn hoạt động: Status = 'Active'
*/

CREATE TABLE CUSTOMERS (
CustomerID INT PRIMARY KEY IDENTITY(1,1),
FullName VARCHAR(100),
Email VARCHAR(100),
City VARCHAR(50),
LastPurchaseDate DATE, -- Ngày mua hàng cuối cùng
Status VARCHAR(20), -- Trạng thái tài khoản (Active, Locked ... )
Gender VARCHAR(10),
Date0fBirth DATE,
Points INT,
Address VARCHAR(255)
); 

INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES
(N'Nguyen Văn A', 'anv@gmail.com', N'Hà Nội', '2025-05-20', 'Active' ),
-- Khách tiềm năng (hơn 6 tháng)
(N'Trần Thị B', 'btt@gmail.com', N'Hà Nội', '2026-02-10', 'Active' ),
-- Moi mua (loai)
(N'Lê Văn C', NULL, N'Ha Noi', '2025-01-15', 'Active' ),
-- Lôi: Không có Email
(N'Phạm Minh D', 'dpm@gmail.com', N'Ha Noi', '2024-12-01', 'Locked' ),
-- Lôi: Tài khoản bị khóa
(N'Hoang An E', 'eha@gmail.com', N'TP HCM', '2025-03-01', 'Active' );
-- Lôi: Sai thành phố

SELECT FullName, Email
FROM CUSTOMERS
WHERE City = N'Hà Nội' AND LastPurchaseDate < '01/10/2025' AND Email IS NOT NULL AND Status = 'Active'