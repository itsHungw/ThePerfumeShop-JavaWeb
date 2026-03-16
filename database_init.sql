-- 1. Khởi tạo Database
USE master;
GO

IF EXISTS (SELECT * FROM sys.databases WHERE name = 'ProductIntroduction')
BEGIN
    ALTER DATABASE ProductIntroduction SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE ProductIntroduction;
END
GO

CREATE DATABASE ProductIntroduction;
GO

USE ProductIntroduction;
GO

-- 2. Tạo bảng Danh mục
CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY IDENTITY(1,1),
    CategoryName NVARCHAR(100) NOT NULL,
    [Status] BIT DEFAULT 1 -- 1: Hoạt động, 0: Đã vô hiệu hóa
);

-- 3. Tạo bảng Sản phẩm
CREATE TABLE Products (
    ProductID INT PRIMARY KEY IDENTITY(1,1),
    ProductName NVARCHAR(200) NOT NULL,
    [Description] NVARCHAR(MAX),
    Price DECIMAL(18, 2) NOT NULL,
    DiscountPrice DECIMAL(18, 2), -- Giá sau khi giảm
    [Image] NVARCHAR(500),
    CategoryID INT,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

-- 4. Tạo bảng Người dùng
CREATE TABLE Users (
    UserID INT PRIMARY KEY IDENTITY(1,1),
    Username VARCHAR(50) UNIQUE NOT NULL,
    [Password] VARCHAR(255) NOT NULL,
    FullName NVARCHAR(100),
    [Role] VARCHAR(20) DEFAULT 'Customer', -- 'Admin' hoặc 'Customer'
    Avatar NVARCHAR(500)
);

-- 5. Tạo bảng Quản lý Session
CREATE TABLE UserSessions (
    SessionID VARCHAR(255) PRIMARY KEY,
    UserID INT NOT NULL,
    LoginTime DATETIME DEFAULT GETDATE(),
    LastActivity DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

-- 6. Tạo bảng Lịch sử xem (Phân tích)
CREATE TABLE ViewsHistory (
    ViewID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT NULL,
    ProductID INT NOT NULL,
    ViewTime DATETIME DEFAULT GETDATE(),
    ProductPrice DECIMAL(18, 2),
    FOREIGN KEY (UserID) REFERENCES Users(UserID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID) ON DELETE CASCADE
);

-- 7. Tạo bảng Giỏ hàng
CREATE TABLE Cart (
    CartID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT DEFAULT 1,
    FOREIGN KEY (UserID) REFERENCES Users(UserID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID) ON DELETE CASCADE
);

-- 8. Tạo bảng Đơn hàng (Orders)
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT NOT NULL,
    OrderDate DATETIME DEFAULT GETDATE(),
    TotalAmount DECIMAL(18, 2) NOT NULL,
    [Status] NVARCHAR(50) DEFAULT N'Chờ xử lý', -- Chờ xử lý, Đã xác nhận, Đang giao, Đã giao, Đã hủy
    FullName NVARCHAR(100),
    Phone VARCHAR(15),
    [Address] NVARCHAR(MAX),
    Note NVARCHAR(MAX),
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

-- 9. Tạo bảng Chi tiết đơn hàng (OrderDetails)
CREATE TABLE OrderDetails (
    DetailID INT PRIMARY KEY IDENTITY(1,1),
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    Price DECIMAL(18, 2) NOT NULL, -- Giá tại thời điểm mua
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID) ON DELETE CASCADE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- 10. Chèn dữ liệu mẫu
INSERT INTO Categories (CategoryName, Status) VALUES 
(N'Nước hoa Nam', 1), 
(N'Nước hoa Nữ', 1), 
(N'Unisex', 1),
(N'Danh mục ẩn', 0);

INSERT INTO Products (ProductName, Price, DiscountPrice, [Description], [Image], CategoryID) VALUES 
(N'Blue de Chanel', 4500000, 4200000, N'Hương thơm nam tính, mạnh mẽ và sang trọng.', 'images/products/chanel.jpg', 1),
(N'Dior Sauvage', 3800000, NULL, N'Bản nhạc hoang dại phiêu lưu của rừng xanh.', 'images/products/dior.webp', 1),
(N'Roja Dove Elysium', 6500000, NULL, N'Đẳng cấp đỉnh cao của giới thượng lưu.', 'images/products/roja.jpg', 1),
(N'Clive Christian No.1', 25000000, 22000000, N'Sản phẩm đắt đỏ và xa xỉ nhất Thế giới.', 'images/products/clive.webp', 3),
(N'Versace Eros', 1800000, 1500000, N'Tươi mát, năng động và đầy đam mê.', 'images/products/versace.png', 1),
(N'Le Labo Santal 33', 5500000, NULL, N'Hương gỗ đặc trưng làm nên thương hiệu.', 'images/products/lelabo.webp', 3),
(N'Marc Jacobs Daisy', 2400000, 2000000, N'Tươi trẻ hương hoa nhè nhẹ quyến rũ.', 'images/products/daisy.webp', 2),
(N'Tom Ford Black Orchid', 3200000, NULL, N'Huyền bí, quyền lực và cực kì sang trọng.', 'images/products/tomford.webp', 2);

INSERT INTO Users (Username, [Password], FullName, [Role]) VALUES 
('admin', '123', N'Quản trị viên Tối cao', 'Admin'),
('hung', '123', N'Nguyễn Vĩnh Hung', 'Customer'),
('customer1', '123', N'Lê Văn A', 'Customer'),
('customer2', '123', N'Trần Thị B', 'Customer'),
('customer3', '123', N'Phạm Văn C', 'Customer');
