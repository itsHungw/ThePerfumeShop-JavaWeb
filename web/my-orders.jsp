<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Đơn hàng của tôi - THE PERFUME</title>
    <jsp:include page="common_head.jsp" />
</head>
<body class="bg-light">
    <jsp:include page="header.jsp" />

    <div class="container py-5">
        <h2 class="mb-4 fw-bold"><i class="bi bi-box-seam me-3 text-warning"></i>LỊCH SỬ ĐƠN HÀNG</h2>
        
        <c:if test="${empty orders}">
            <div class="card border-0 shadow-sm p-5 text-center rounded-4">
                <i class="bi bi-journal-x text-muted" style="font-size: 4rem;"></i>
                <p class="mt-3 lead text-muted">Bạn chưa có đơn hàng nào.</p>
                <a href="home" class="btn btn-dark rounded-pill px-4 mt-2">Mua sắm ngay bây giờ</a>
            </div>
        </c:if>

        <c:if test="${not empty orders}">
            <div class="table-responsive">
                <table class="table table-hover align-middle bg-white rounded-4 shadow-sm overflow-hidden">
                    <thead class="table-dark">
                        <tr>
                            <th class="ps-4">Mã đơn</th>
                            <th>Ngày đặt</th>
                            <th>Người nhận</th>
                            <th>Tổng tiền</th>
                            <th>Trạng thái</th>
                            <th class="text-center">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${orders}" var="o">
                            <tr>
                                <td class="ps-4 fw-bold text-warning">#${o.orderId}</td>
                                <td><fmt:formatDate value="${o.orderDate}" pattern="dd/MM/yyyy HH:mm"/></td>
                                <td>${o.fullName}</td>
                                <td class="fw-bold">
                                    <fmt:formatNumber value="${o.totalAmount}" type="currency" currencySymbol="₫" maxFractionDigits="0" />
                                </td>
                                <td>
                                    <c:set var="badgeClass" value="bg-secondary" />
                                    <c:if test="${o.status == 'Chờ xử lý'}"><c:set var="badgeClass" value="bg-warning text-dark" /></c:if>
                                    <c:if test="${o.status == 'Đã xác nhận'}"><c:set var="badgeClass" value="bg-info text-dark" /></c:if>
                                    <c:if test="${o.status == 'Đang giao'}"><c:set var="badgeClass" value="bg-primary" /></c:if>
                                    <c:if test="${o.status == 'Đã giao'}"><c:set var="badgeClass" value="bg-success" /></c:if>
                                    <c:if test="${o.status == 'Đã hủy'}"><c:set var="badgeClass" value="bg-danger" /></c:if>
                                    <span class="badge ${badgeClass} rounded-pill px-3">${o.status}</span>
                                </td>
                                <td class="text-center">
                                    <a href="order-detail?id=${o.orderId}" class="btn btn-sm btn-outline-dark rounded-pill px-3">Chi tiết</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:if>
    </div>

    <jsp:include page="footer.jsp" />
</body>
</html>
