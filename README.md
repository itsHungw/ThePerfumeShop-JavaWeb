# Hệ thống Quản lý và Giới thiệu Sản phẩm Nước hoa (Product Introduction System)

Dự án này là một ứng dụng web được xây dựng bằng Java Servlet và JSP, cho phép người dùng xem, tìm kiếm và mua các sản phẩm nước hoa cao cấp, đồng thời cung cấp giao diện quản trị cho người quản lý cửa hàng.

##  Tính năng chính

###  Dành cho Khách hàng (Client)
- **Trang chủ**: Hiển thị danh sách sản phẩm nổi bật và mới nhất.
- **Danh mục sản phẩm**: Lọc sản phẩm theo danh mục (Nước hoa Nam, Nữ, Unisex).
- **Chi tiết sản phẩm**: Xem thông tin chi tiết, giá (bao gồm giá giảm) và mô tả sản phẩm.
- **Giỏ hàng**: Thêm sản phẩm vào giỏ hàng, cập nhật số lượng và xóa sản phẩm.
- **Thanh toán**: Quy trình đặt hàng đơn giản với thông tin giao hàng.
- **Quản lý tài khoản**: Đăng ký, đăng nhập và cập nhật thông tin cá nhân.
- **Lịch sử đơn hàng**: Theo dõi trạng thái các đơn hàng đã đặt.

###  Dành cho Quản trị viên (Admin)
- **Bảng điều khiển (Dashboard)**: Xem tổng quan về hoạt động của hệ thống.
- **Quản lý sản phẩm**: Thêm, sửa, xóa thông tin sản phẩm và hình ảnh.
- **Quản lý danh mục**: Quản lý các loại nước hoa và trạng thái hoạt động.
- **Quản lý người dùng**: Xem danh sách khách hàng và quản lý tài khoản.
- **Quản lý đơn hàng**: Cập nhật trạng thái đơn hàng (Chờ xử lý, Đã xác nhận, Đang giao, Đã giao, Đã hủy).

## Công nghệ sử dụng

- **Ngôn ngữ**: Java (JDK 8 trở lên)
- **Web Framework**: Java Servlet & JSP
- **Cơ sở dữ liệu**: Microsoft SQL Server
- **Kết nối DB**: JDBC (SQL Server Driver)
- **Frontend**: HTML5, CSS3, JavaScript (Vanilla JS)
- **Công cụ xây dựng**: Apache Ant
- **IDE**: NetBeans / IntelliJ IDEA

## Cấu trúc thư mục

```text
NguyenVinhHung_SE200559/
├── src/java/
│   ├── controller/      # Các Servlet xử lý yêu cầu (Admin, Auth, Client)
│   ├── dal/             # Lớp truy cập dữ liệu (Data Access Layer - DAOs)
│   ├── filter/          # Các bộ lọc phân quyền và xác thực
│   ├── model/           # Các lớp thực thể (Entities: Product, User, Order...)
│   └── utils/           # Các lớp tiện ích (Kết nối Database)
├── web/
│   ├── admin/           # Các trang JSP dành cho quản trị viên
│   ├── images/          # Hình ảnh sản phẩm và giao diện
│   ├── WEB-INF/         # Cấu hình ứng dụng (web.xml)
│   └── *.jsp           # Các trang JSP dành cho khách hàng
├── database_init.sql    # Script khởi tạo cơ sở dữ liệu
└── build.xml           # Tệp cấu hình build dự án
```

## Hướng dẫn cài đặt

### 1. Chuẩn bị cơ sở dữ liệu
- Mở **SQL Server Management Studio (SSMS)**.
- Chạy script trong tệp `database_init.sql` để tạo cơ sở dữ liệu `ProductIntroduction` và dữ liệu mẫu.

### 2. Cấu hình kết nối
- Mở tệp `src/java/utils/ConnectDB.java`.
- Cập nhật thông tin `user` và `pass` phù hợp với tài khoản SQL Server của bạn (mặc định là `sa`/`123`).

### 3. Chạy dự án
- Mở dự án bằng **NetBeans**.
- Chuột phải vào project và chọn **Clean and Build**.
- Chọn **Run** để chạy ứng dụng trên máy chủ (Tomcat hoặc GlassFish).

## Tài khoản dùng thử

| Vai trò | Username | Password |
| :--- | :--- | :--- |
| **Quản trị viên** | `admin` | `123` |
| **Khách hàng** | `hung` | `123` |
| **Khách hàng 1** | `customer1` | `123` |

---
*Dự án được thực hiện bởi Nguyễn Vĩnh Hưng - SE200559.*
