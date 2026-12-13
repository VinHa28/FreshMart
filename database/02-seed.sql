-- FreshMart: sample data. Run once, right after 01-schema.sql.
-- Demo accounts (local development only), all with password: Freshmart@123
--   Employees : admin@freshmart.local, staff@freshmart.local
--   Customers : khachhang1, khachhang2
-- Hashes use the ASP.NET Core Identity format, so PasswordHasher<T> can verify them.
-- Image columns hold file names only; add the files under wwwroot/images later.
USE FreshMart;
GO
SET NOCOUNT ON;
SET XACT_ABORT ON;

IF EXISTS (SELECT 1 FROM dbo.Roles)
BEGIN
    RAISERROR(N'FreshMart already has data, seed skipped.', 16, 1);
    RETURN;
END;

BEGIN TRANSACTION;

INSERT INTO dbo.Roles (RoleName) VALUES (N'Admin'), (N'Staff');

INSERT INTO dbo.Employees (FullName, Email, PasswordHash, RoleId) VALUES
 (N'Quản trị viên', N'admin@freshmart.local', N'AQAAAAEAACcQAAAAEHC3WDV1ZM0cWQuS63LWOLch0N+lYkpO8VTspL1FeD/X74q0vbjSI6nWChq9c0SmFQ==', 1),
 (N'Nhân viên bán hàng', N'staff@freshmart.local', N'AQAAAAEAACcQAAAAEEpPbnDCItt5fvKiIIvp/OeTrZMIo4pOE8IHwM+vlXVU3Mz7FN1J05YAuYJU/JTSnA==', 2);

INSERT INTO dbo.Customers (Username, PasswordHash, FullName, Email, PhoneNumber, Address, DateOfBirth, IsActive) VALUES
 (N'khachhang1', N'AQAAAAEAACcQAAAAEKa5VuNHhXwuX00T8eudpEzwujFBDaoPsHJTltVP0jn3HVSXzv0RVmHefgbLgJeC7Q==',
  N'Nguyễn Văn An', N'an@example.com', '0900000001', N'12 Lê Lợi, Quận 1, TP.HCM', '1998-05-20', 1),
 (N'khachhang2', N'AQAAAAEAACcQAAAAEJl4I64/tSD5r+/RgMO6WJn4W6c/DAexPUNwB8QGTfY0DWRtbIjUlZtTiwFzYv9ZaA==',
  N'Trần Thị Bình', N'binh@example.com', '0900000002', N'45 Trần Phú, Đà Nẵng', '2000-11-02', 1);

INSERT INTO dbo.Categories (CategoryName, Description, Image) VALUES
 (N'Rau củ',       N'Rau củ tươi mỗi ngày',          N'vegetables.jpg'),
 (N'Trái cây',     N'Trái cây trong nước và nhập khẩu', N'fruits.jpg'),
 (N'Thịt và cá',   N'Thịt, cá, hải sản',             N'meat-fish.jpg'),
 (N'Sữa và trứng', N'Sữa, sữa chua, phô mai, trứng', N'dairy-eggs.jpg'),
 (N'Đồ uống',      N'Nước ép, trà, cà phê',          N'drinks.jpg');

INSERT INTO dbo.Suppliers (CompanyName, Email, PhoneNumber, Address) VALUES
 (N'Nông trại Đà Lạt',        N'dalat@example.com',  '0900000101', N'Đà Lạt, Lâm Đồng'),
 (N'Trái cây Miền Tây',       N'mientay@example.com','0900000102', N'Cái Bè, Tiền Giang'),
 (N'Thực phẩm Sạch Việt',     N'sachviet@example.com','0900000103', N'Biên Hòa, Đồng Nai'),
 (N'Công ty Đồ uống ABC',     N'abc@example.com',    '0900000104', N'Thủ Đức, TP.HCM');

INSERT INTO dbo.Products (ProductName, CategoryId, SupplierId, UnitPrice, DiscountPercent, StockQuantity, Image, Description, IsFeatured) VALUES
 (N'Cà rốt Đà Lạt 1kg',        1, 1,  30000,  0, 100, N'carrot.jpg',        N'Cà rốt giòn, ngọt, trồng tại Đà Lạt.', 0),
 (N'Bông cải xanh 500g',       1, 1,  25000, 10,  80, N'broccoli.jpg',      N'Bông cải xanh tươi, thu hoạch trong ngày.', 1),
 (N'Cà chua bi 500g',          1, 1,  28000,  0,  90, N'cherry-tomato.jpg', N'Cà chua bi chín mọng.', 0),
 (N'Xà lách thủy canh 300g',   1, 1,  22000,  0,  60, N'lettuce.jpg',       N'Xà lách trồng thủy canh.', 0),
 (N'Khoai tây 1kg',            1, 1,  35000,  5, 150, N'potato.jpg',        N'Khoai tây vàng Đà Lạt.', 0),
 (N'Dưa leo 500g',             1, 1,  15000,  0, 120, N'cucumber.jpg',      N'Dưa leo baby giòn mát.', 0),
 (N'Dâu tây 500g',             2, 1, 120000,  0,  40, N'strawberry.jpg',    N'Dâu tây Đà Lạt.', 1),
 (N'Táo đỏ 1kg',               2, 2,  85000, 15,  60, N'apple.jpg',         N'Táo đỏ giòn ngọt.', 0),
 (N'Xoài cát Hòa Lộc 1kg',     2, 2,  90000,  0,  50, N'mango.jpg',         N'Xoài cát thơm, ngọt đậm.', 1),
 (N'Bưởi da xanh 1 quả',       2, 2,  65000,  0,  45, N'pomelo.jpg',        N'Bưởi da xanh ruột hồng.', 0),
 (N'Chuối già 1kg',            2, 2,  25000,  0, 100, N'banana.jpg',        N'Chuối chín tự nhiên.', 0),
 (N'Cam sành 1kg',             2, 2,  40000, 10, 110, N'orange.jpg',        N'Cam sành nhiều nước.', 0),
 (N'Ức gà phi lê 500g',        3, 3,  55000,  0,  70, N'chicken-breast.jpg',N'Ức gà tươi đã lọc xương.', 0),
 (N'Thịt ba rọi 500g',         3, 3,  85000,  0,  50, N'pork-belly.jpg',    N'Ba rọi heo tươi.', 0),
 (N'Thăn bò 300g',             3, 3, 135000, 10,  30, N'beef.jpg',          N'Thăn bò mềm, ít mỡ.', 1),
 (N'Cá hồi phi lê 300g',       3, 3, 180000,  5,  25, N'salmon.jpg',        N'Cá hồi phi lê ướp lạnh.', 1),
 (N'Tôm thẻ 500g',             3, 3, 110000,  0,  40, N'shrimp.jpg',        N'Tôm thẻ tươi.', 0),
 (N'Sữa tươi không đường 1L',  4, 4,  35000,  0, 200, N'milk.jpg',          N'Sữa tươi tiệt trùng.', 0),
 (N'Sữa chua 4 hộp',           4, 4,  28000,  0, 150, N'yogurt.jpg',        N'Sữa chua ít đường.', 0),
 (N'Trứng gà hộp 10 quả',      4, 3,  32000,  0, 180, N'eggs.jpg',          N'Trứng gà sạch.', 1),
 (N'Phô mai lát 200g',         4, 4,  48000,  0,  70, N'cheese.jpg',        N'Phô mai lát ăn kèm bánh mì.', 0),
 (N'Nước cam ép 1L',           5, 4,  45000,  0, 120, N'orange-juice.jpg',  N'Nước cam ép nguyên chất.', 0),
 (N'Trà xanh đóng chai',       5, 4,  12000,  5, 300, N'green-tea.jpg',     N'Trà xanh chai 500ml.', 0),
 (N'Cà phê rang xay 500g',     5, 4,  95000, 10,  60, N'coffee.jpg',        N'Cà phê rang xay đậm vị.', 0);

INSERT INTO dbo.OrderStatuses (StatusId, StatusName) VALUES
 (0, N'Mới đặt'), (1, N'Đã xác nhận'), (2, N'Đang giao'), (3, N'Hoàn thành'), (-1, N'Đã hủy');

-- Order 1: completed, paid on delivery. Order 2: new.
INSERT INTO dbo.Orders (CustomerId, OrderDate, DeliveryDate, ReceiverName, ShippingAddress, ReceiverPhone, ShippingFee, PaymentMethod, IsPaid, StatusId, EmployeeId) VALUES
 (1, DATEADD(DAY, -7, SYSDATETIME()), DATEADD(DAY, -5, SYSDATETIME()), N'Nguyễn Văn An', N'12 Lê Lợi, Quận 1, TP.HCM', '0900000001', 20000, 'COD', 1, 3, 2),
 (2, DATEADD(DAY, -1, SYSDATETIME()), NULL, N'Trần Thị Bình', N'45 Trần Phú, Đà Nẵng', '0900000002', 30000, 'COD', 0, 0, NULL);

INSERT INTO dbo.OrderDetails (OrderId, ProductId, UnitPrice, Quantity, DiscountPercent) VALUES
 (1,  1,  30000, 2,  0),
 (1,  7, 120000, 1,  0),
 (1, 20,  32000, 1,  0),
 (2,  8,  85000, 1, 15),
 (2, 22,  45000, 2,  0);

INSERT INTO dbo.Reviews (CustomerId, ProductId, Rating, Comment) VALUES
 (1,  1, 5, N'Cà rốt tươi, giao nhanh.'),
 (1,  7, 4, N'Dâu ngon, hơi nhỏ.'),
 (1, 20, 5, N'Trứng không bị vỡ quả nào.');

INSERT INTO dbo.Banners (Title, Image, LinkUrl, DisplayOrder) VALUES
 (N'Rau củ tươi mỗi ngày', N'banner-vegetables.jpg', N'/', 1),
 (N'Trái cây giảm giá',    N'banner-fruits.jpg',     N'/', 2);

COMMIT TRANSACTION;
PRINT N'Seed completed.';
GO
