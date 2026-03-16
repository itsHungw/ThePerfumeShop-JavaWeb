<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
            <!DOCTYPE html>
            <html>

            <head>
    <title>Thanh toán - THE PERFUME</title>
    <jsp:include page="common_head.jsp" />
    <style>
        .checkout-box { background: white; border-radius: 20px; box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05); }
    </style>
</head>

<body class="bg-light">
    <jsp:include page="header.jsp" />

                <div class="container py-5">
                    <h2 class="mb-5 text-center fw-bold">XÁC NHẬN THANH TOÁN</h2>

                    <form action="checkout" method="post">
                        <div class="row g-5">
                            <!-- Cột trái: Thông tin nhận hàng -->
                            <div class="col-md-7">
                                <div class="checkout-box p-4 border-0">
                                    <h4 class="mb-4 border-bottom pb-2"><i
                                            class="bi bi-geo-alt me-2 text-warning"></i>Thông tin nhận hàng</h4>

                                    <div class="mb-3">
                                        <label class="form-label fw-bold">Họ và Tên người nhận</label>
                                        <input type="text" name="name" class="form-control" value="${user.fullName}"
                                            required>
                                    </div>

                                    <div class="row mb-3">
                                        <div class="col-md-6">
                                            <label class="form-label fw-bold">Số điện thoại</label>
                                            <input type="text" name="phone" class="form-control" required
                                                placeholder="09xxxxxxx">
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label fw-bold">Email (không bắt buộc)</label>
                                            <input type="email" class="form-control" value="${user.username}@gmail.com"
                                                disabled>
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        <label class="form-label fw-bold">Địa chỉ giao hàng</label>
                                        <textarea name="address" class="form-control" rows="3" required
                                            placeholder="Số nhà, tên đường, phường/xã, quận/huyện..."></textarea>
                                    </div>

                                    <div class="mb-3">
                                        <label class="form-label fw-bold">Ghi chú cho Shipper</label>
                                        <textarea name="note" class="form-control" rows="2"
                                            placeholder="Ví dụ: Giao sau giờ hành chính..."></textarea>
                                    </div>
                                </div>
                            </div>

                            <!-- Cột phải: Tóm tắt đơn hàng -->
                            <div class="col-md-5">
                                <div class="checkout-box p-4 border-0">
                                    <h4 class="mb-4 border-bottom pb-2"><i
                                            class="bi bi-cart-check me-2 text-warning"></i>Tóm tắt đơn hàng</h4>
                                    <div class="order-items mb-4" style="max-height: 300px; overflow-y: auto;">
                                        <c:forEach items="${items}" var="item">
                                            <div class="d-flex align-items-center mb-3">
                                                <img src="${item.product.image}" class="rounded me-3"
                                                    style="width: 60px; height: 60px; object-fit: cover;">
                                                <div class="flex-grow-1">
                                                    <h6 class="mb-0 text-truncate" style="max-width: 150px;">
                                                        ${item.product.productName}</h6>
                                                    <small class="text-muted">SL: ${item.quantity}</small>
                                                </div>
                                                <div class="fw-bold">
                                                    <fmt:formatNumber value="${item.total}" type="currency"
                                                        currencySymbol="₫" maxFractionDigits="0" />
                                                </div>
                                            </div>
                                        </c:forEach>
                                    </div>

                                    <hr>

                                    <div class="d-flex justify-content-between mb-2">
                                        <span class="text-muted">Tạm tính:</span>
                                        <span>
                                            <fmt:formatNumber value="${totalAll}" type="currency" currencySymbol="₫"
                                                maxFractionDigits="0" />
                                        </span>
                                    </div>
                                    <div class="d-flex justify-content-between mb-2">
                                        <span class="text-muted">Phí giao hàng:</span>
                                        <span class="text-success">Miễn phí</span>
                                    </div>
                                    <div class="d-flex justify-content-between h4 fw-bold mt-3">
                                        <span>TỔNG CỘNG:</span>
                                        <span style="color: #c5a059;">
                                            <fmt:formatNumber value="${totalAll}" type="currency" currencySymbol="₫"
                                                maxFractionDigits="0" />
                                        </span>
                                    </div>

                                    <button type="submit" class="btn premium-btn w-100 py-3 mt-4 fw-bold shadow-sm">ĐẶT
                                        HÀNG NGAY</button>
                                    <a href="cart" class="btn btn-outline-secondary w-100 mt-2 rounded-pill">Quay lại
                                        giỏ hàng</a>
                                </div>
                            </div>
                        </div>
                    </form>
                </div>

                <jsp:include page="footer.jsp" />
            </body>

            </html>