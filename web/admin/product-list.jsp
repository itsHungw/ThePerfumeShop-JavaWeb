<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Admin Dashboard - THE PERFUME</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
                <link rel="stylesheet"
                    href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
</head>

            <body class="bg-light">
                <jsp:include page="sidebar.jsp">
                    <jsp:param name="active" value="product" />
                </jsp:include>

                <div class="content">
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <h2>Quản lý sản phẩm</h2>
                        <a href="add" class="btn btn-dark"><i class="bi bi-plus-lg me-2"></i>Thêm sản phẩm</a>
                    </div>

                    <div class="card border-none shadow-sm">
                        <div class="card-body">
                            <table class="table table-hover align-middle">
                                <thead class="table-light">
                                    <tr>
                                        <th>ID</th>
                                        <th>Ảnh</th>
                                        <th>Tên sản phẩm</th>
                                        <th>Giá gốc</th>
                                        <th>Giá KM</th>
                                        <th>Thao tác</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${products}" var="p">
                                        <tr>
                                            <td>${p.productId}</td>
                                            <td><img src="../${p.image}" class="product-img"></td>
                                            <td>
                                                <div class="fw-bold">${p.productName}</div>
                                            </td>
                                            <td>
                                                <fmt:formatNumber value="${p.price}" type="currency"
                                                    currencySymbol="₫" />
                                            </td>
                                            <td>
                                                <c:if test="${p.discountPrice != null}">
                                                    <span class="text-danger">
                                                        <fmt:formatNumber value="${p.discountPrice}" type="currency"
                                                            currencySymbol="₫" />
                                                    </span>
                                                </c:if>
                                                <c:if test="${p.discountPrice == null}">---</c:if>
                                            </td>
                                            <td>
                                                <a href="update?id=${p.productId}"
                                                    class="btn btn-sm btn-outline-primary"><i
                                                        class="bi bi-pencil"></i></a>
                                                <a href="delete?id=${p.productId}" class="btn btn-sm btn-outline-danger"
                                                    onclick="return confirm('Xóa sản phẩm này?')"><i
                                                        class="bi bi-trash"></i></a>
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
                                                <a class="page-link" href="product?page=${i}"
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