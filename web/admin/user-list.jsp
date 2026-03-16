<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Quản lý Người dùng - Admin Panel</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        .sidebar { height: 100vh; background: #212529; color: white; padding-top: 20px; position: fixed; width: 250px; }
        .content { margin-left: 250px; padding: 30px; }
        .nav-link { color: #adb5bd; }
        .nav-link.active { color: white; background: #c5a059; border-radius: 5px; }
    </style>
</head>
<body class="bg-light">
    <!-- Include Sidebar tương tự admin/product-list.jsp -->
    <jsp:include page="sidebar.jsp">
        <jsp:param name="active" value="user" />
    </jsp:include>

    <div class="content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2>Quản lý Người dùng</h2>
            <!-- Không cho Add User bằng tay vì đăng ký ở User, chỉ cho Sửa/Xóa. Có thể làm Form riêng nếu cần -->
        </div>

        <div class="card border-none shadow-sm">
            <div class="card-body">
                <table class="table table-hover align-middle">
                    <thead class="table-light">
                        <tr>
                            <th>ID</th>
                            <th>Avatar</th>
                            <th>Username</th>
                            <th>Họ và Tên</th>
                            <th>Role</th>
                            <th>Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${users}" var="u">
                            <tr>
                                <td>${u.userId}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${not empty u.avatar}">
                                            <img src="../${u.avatar}" alt="avatar" class="rounded-circle" style="width: 40px; height: 40px; object-fit: cover;">
                                        </c:when>
                                        <c:otherwise>
                                            <i class="bi bi-person-circle text-secondary fs-3"></i>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td><div class="fw-bold">${u.username}</div></td>
                                <td>${u.fullName}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${u.role == 'Admin'}"><span class="badge bg-danger">Admin</span></c:when>
                                        <c:otherwise><span class="badge bg-secondary">Customer</span></c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <!-- Không cho tự Xóa chính mình (Ví dụ hiện tại đang là sessionScope.user) -->
                                    <c:if test="${sessionScope.user.userId != u.userId}">
                                        <a href="user-update?id=${u.userId}" class="btn btn-sm btn-outline-primary"><i class="bi bi-pencil"></i> Sửa Quyền</a>
                                        <a href="user-delete?id=${u.userId}" class="btn btn-sm btn-outline-danger" onclick="return confirm('Bạn có chắc muốn xóa vĩnh viễn user này cùng toàn bộ Giỏ hàng + Lịch sử xem không?')"><i class="bi bi-trash"></i> Xóa</a>
                                    </c:if>
                                    <c:if test="${sessionScope.user.userId == u.userId}">
                                        <small class="text-muted">(Đang đăng nhập)</small>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
                
                <!-- Bắt đầu Phân Trang -->
                <c:if test="${totalPages > 1}">
                    <nav class="mt-4">
                        <ul class="pagination justify-content-center">
                            <c:forEach begin="1" end="${totalPages}" var="i">
                                <li class="page-item ${pageIndex == i ? 'active' : ''}">
                                    <a class="page-link" href="user?page=${i}"
                                        style="${pageIndex == i ? 'background-color: #c5a059; border-color: #c5a059;' : 'color: #1a1a1a;'}">${i}</a>
                                </li>
                            </c:forEach>
                        </ul>
                    </nav>
                </c:if>
                <!-- Kết thúc Phân Trang -->
            </div>
        </div>
    </div>
</body>
</html>
