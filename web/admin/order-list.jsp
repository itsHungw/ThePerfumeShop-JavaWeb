<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Quản lý đơn hàng - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
</head>
<body class="bg-light">
    <jsp:include page="sidebar.jsp">
        <jsp:param name="active" value="order"/>
    </jsp:include>

    <div class="content">
        <div class="bg-white p-4 rounded-4 shadow-sm">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h2 class="fw-bold mb-0">Quản lý Đơn hàng</h2>
                </div>

                <div class="table-responsive">
                    <table class="table table-hover align-middle">
                        <thead class="table-light">
                            <tr>
                                <th>Mã đơn</th>
                                <th>Ngày đặt</th>
                                <th>Khách hàng</th>
                                <th>Tổng tiền</th>
                                <th>Trạng thái</th>
                                <th class="text-center">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${orders}" var="o">
                                <tr>
                                    <td class="fw-bold">#${o.orderId}</td>
                                    <td><fmt:formatDate value="${o.orderDate}" pattern="dd/MM/yyyy HH:mm"/></td>
                                    <td>
                                        <div class="fw-bold">${o.fullName}</div>
                                        <small class="text-muted">${o.phone}</small>
                                    </td>
                                    <td class="fw-bold text-dark">
                                        <fmt:formatNumber value="${o.totalAmount}" type="currency" currencySymbol="₫" maxFractionDigits="0" />
                                    </td>
                                    <td>
                                        <form action="order-status" method="post" class="d-flex gap-2 align-items-center">
                                            <input type="hidden" name="id" value="${o.orderId}">
                                            <select name="status" class="form-select form-select-sm rounded-pill" style="width: 140px;" onchange="this.form.submit()">
                                                <option value="Chờ xử lý" ${o.status == 'Chờ xử lý' ? 'selected' : ''}>Chờ xử lý</option>
                                                <option value="Đã xác nhận" ${o.status == 'Đã xác nhận' ? 'selected' : ''}>Xác nhận</option>
                                                <option value="Đang giao" ${o.status == 'Đang giao' ? 'selected' : ''}>Đang giao</option>
                                                <option value="Đã giao" ${o.status == 'Đã giao' ? 'selected' : ''}>Đã giao</option>
                                                <option value="Đã hủy" ${o.status == 'Đã hủy' ? 'selected' : ''}>Đã hủy</option>
                                            </select>
                                        </form>
                                    </td>
                                    <td class="text-center">
                                        <a href="order-detail?id=${o.orderId}" class="btn btn-sm btn-outline-dark rounded-pill">
                                            <i class="bi bi-eye"></i> Xem
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
