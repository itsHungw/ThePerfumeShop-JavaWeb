<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
            <!DOCTYPE html>
            <html>

            <head>
    <title>Giỏ hàng của bạn - THE PERFUME</title>
    <jsp:include page="common_head.jsp" />
    <style>
        .cart-container { background: white; border-radius: 20px; box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05); padding: 30px; }
        .product-thumb { width: 80px; height: 80px; object-fit: cover; border-radius: 10px; }
    </style>
</head>

            <body>
                <jsp:include page="header.jsp" />

                <div class="container">
                    <div class="cart-container">
                        <h2 class="mb-4">Giỏ hàng của bạn</h2>

                        <c:if test="${items.size() == 0}">
                            <div class="text-center py-5">
                                <i class="bi bi-cart-x" style="font-size: 4rem; color: #ccc;"></i>
                                <p class="mt-3 text-muted">Giỏ hàng đang trống.</p>
                                <a href="home" class="btn btn-premium px-4">Tiếp tục mua sắm</a>
                            </div>
                        </c:if>

                        <c:if test="${items.size() > 0}">
                            <div class="table-responsive">
                                <table class="table align-middle">
                                    <thead class="table-light">
                                        <tr>
                                            <th>Sản phẩm</th>
                                            <th>Đơn giá</th>
                                            <th>Số lượng</th>
                                            <th>Thành tiền</th>
                                            <th></th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach items="${items}" var="item">
                                            <tr>
                                                <td>
                                                    <div class="d-flex align-items-center">
                                                        <img src="${item.product.image}"
                                                            alt="${item.product.productName}"
                                                            class="product-thumb me-3">
                                                        <div>
                                                            <h6 class="mb-0">${item.product.productName}</h6>
                                                        </div>
                                                    </div>
                                                </td>
                                                <td>
                                                    <fmt:formatNumber value="${item.product.currentPrice}"
                                                        type="currency" currencySymbol="₫" />
                                                </td>
                                                <td>
                                                    <span class="badge bg-light text-dark p-2">${item.quantity}</span>
                                                </td>
                                                <td class="fw-bold">
                                                    <fmt:formatNumber value="${item.total}" type="currency"
                                                        currencySymbol="₫" maxFractionDigits="0" />
                                                </td>
                                                <td>
                                                    <a href="remove-cart?id=${item.cartId}" class="text-danger"><i
                                                            class="bi bi-trash"></i></a>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>

                            <div class="row mt-5">
                                <div class="col-md-6">
                                    <a href="home" class="btn btn-outline-secondary px-4">← Mua thêm</a>
                                </div>
                                <div class="col-md-6 text-end">
                                    <div class="mb-3">
                                        <span class="text-muted h5 me-3">Tổng cộng:</span>
                                        <span class="h3 fw-bold text-dark">
                                            <fmt:formatNumber value="${totalAll}" type="currency" currencySymbol="₫" />
                                        </span>
                                    </div>
                                    <a href="checkout" class="btn btn-premium px-5 py-2 h5 fw-bold">TIẾN HÀNH THANH TOÁN</a>
                                </div>
                            </div>
                        </c:if>
                    </div>
                </div>
            </body>

            </html>