<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Quản lý Danh mục - Admin Panel</title>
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
    <jsp:include page="sidebar.jsp">
        <jsp:param name="active" value="category" />
    </jsp:include>

    <div class="content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2>Quản lý danh mục</h2>
            <a href="category-add" class="btn btn-dark"><i class="bi bi-plus-lg me-2"></i>Thêm danh mục</a>
        </div>

        <div class="card border-none shadow-sm">
            <div class="card-body">
                <table class="table table-hover align-middle">
                    <thead class="table-light">
                        <tr>
                            <th>ID</th>
                            <th>Tên danh mục</th>
                            <th>Trạng thái</th>
                            <th>Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${categories}" var="c">
                            <tr>
                                <td>${c.categoryId}</td>
                                <td><div class="fw-bold">${c.categoryName}</div></td>
                                <td>
                                    <c:if test="${c.status}">
                                        <span class="badge bg-success">Hoạt động</span>
                                    </c:if>
                                    <c:if test="${!c.status}">
                                        <span class="badge bg-danger">Vô hiệu hóa</span>
                                    </c:if>
                                </td>
                                <td>
                                    <a href="category-update?id=${c.categoryId}" class="btn btn-sm btn-outline-primary"><i class="bi bi-pencil"></i> Sửa</a>
                                    <c:if test="${c.status}">
                                    <a href="category-delete?id=${c.categoryId}" class="btn btn-sm btn-outline-warning" onclick="return confirm('Tạm ngưng danh mục này sẽ làm khách không thấy được. Xác nhận?')"><i class="bi bi-dash-circle"></i> Ngưng HĐ</a>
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
                                    <a class="page-link" href="category?page=${i}"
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
