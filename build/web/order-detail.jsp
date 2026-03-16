<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Chi tiết đơn hàng - THE PERFUME</title>
    <jsp:include page="common_head.jsp" />
</head>
<body class="bg-light">
    <jsp:include page="header.jsp" />

    <div class="container py-5">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="my-orders" class="text-decoration-none">Đơn hàng của tôi</a></li>
                <li class="breadcrumb-item active">Chi tiết #${order.orderId}</li>
            </ol>
        </nav>

        <div class="row g-4 mt-2">
            <!-- Thông tin vận chuyển -->
            <div class="col-md-4">
                <div class="card border-0 shadow-sm rounded-4 h-100 p-3">
                    <h5 class="fw-bold border-bottom pb-2 mb-3">Người nhận</h5>
                    <p class="mb-1 fw-bold text-dark">${order.fullName}</p>
                    <p class="mb-1 text-muted"><i class="bi bi-telephone me-2"></i>${order.phone}</p>
                    <p class="text-muted"><i class="bi bi-geo-alt me-2"></i>${order.address}</p>
                    
                    <h5 class="fw-bold border-bottom pb-2 mb-3 mt-3">Ghi chú</h5>
                    <p class="small text-muted fst-italic">${empty order.note ? 'Không có ghi chú.' : order.note}</p>
                </div>
            </div>

            <!-- Trạng thái & Sản phẩm -->
            <div class="col-md-8">
                <div class="card border-0 shadow-sm rounded-4 p-4">
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <h4 class="mb-0 fw-bold">Đơn hàng #${order.orderId}</h4>
                        <span class="badge bg-warning text-dark fs-6 rounded-pill px-3 py-2">${order.status}</span>
                    </div>

                    <div class="table-responsive">
                        <table class="table table-borderless align-middle">
                            <thead class="text-muted small text-uppercase">
                                <tr>
                                    <th>Sản phẩm</th>
                                    <th class="text-center">Số lượng</th>
                                    <th class="text-end">Đơn giá</th>
                                    <th class="text-end">Thành tiền</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${order.details}" var="d">
                                    <tr class="border-bottom">
                                        <td class="py-3">
                                            <div class="d-flex align-items-center">
                                                <img src="${d.product.image}" class="rounded me-3" style="width: 50px; height: 50px; object-fit: cover;">
                                                <span class="fw-bold">${d.product.productName}</span>
                                            </div>
                                        </td>
                                        <td class="text-center">x${d.quantity}</td>
                                        <td class="text-end">
                                            <fmt:formatNumber value="${d.price}" type="currency" currencySymbol="₫" maxFractionDigits="0" />
                                        </td>
                                        <td class="text-end fw-bold">
                                            <fmt:formatNumber value="${d.price * d.quantity}" type="currency" currencySymbol="₫" maxFractionDigits="0" />
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>

                    <div class="row justify-content-end mt-4">
                        <div class="col-md-6 text-end">
                            <div class="d-flex justify-content-between mb-2">
                                <span class="text-muted">Tổng phụ:</span>
                                <span><fmt:formatNumber value="${order.totalAmount}" type="currency" currencySymbol="₫" maxFractionDigits="0" /></span>
                            </div>
                            <div class="d-flex justify-content-between h4 fw-bold text-dark mt-2 pt-2 border-top">
                                <span>TỔNG THANH TOÁN:</span>
                                <span style="color: #c5a059;"><fmt:formatNumber value="${order.totalAmount}" type="currency" currencySymbol="₫" maxFractionDigits="0" /></span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <jsp:include page="footer.jsp" />
</body>
</html>
