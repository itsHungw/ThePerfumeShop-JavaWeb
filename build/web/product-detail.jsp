<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>${product.productName} - THE PERFUME</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
                <link rel="stylesheet"
                    href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
                <style>
                    :root {
                        --premium-gold: #c5a059;
                        --premium-black: #1a1a1a;
                    }

                    .navbar {
                        background: var(--premium-black);
                    }

                    .product-img {
                        width: 100%;
                        border-radius: 20px;
                        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
                    }

                    .price-tag {
                        font-size: 2.5rem;
                        color: var(--premium-gold);
                        font-weight: bold;
                    }

                    .btn-premium {
                        background: var(--premium-gold);
                        color: white;
                        border: none;
                        padding: 12px 30px;
                        border-radius: 30px;
                    }
                </style>
            </head>

            <body class="bg-light">
                <jsp:include page="header.jsp" />

                <div class="container">
                    <div class="row">
                        <div class="col-md-6 mb-4">
                            <img src="${product.image}" class="product-img">
                        </div>
                        <div class="col-md-6 p-4">
                            <nav aria-label="breadcrumb">
                                <ol class="breadcrumb">
                                    <li class="breadcrumb-item"><a href="home"
                                            class="text-decoration-none text-muted">Trang chủ</a></li>
                                    <li class="breadcrumb-item text-warning">${product.productName}</li>
                                </ol>
                            </nav>

                            <h1 class="display-4 fw-bold mb-3">${product.productName}</h1>

                            <div class="mb-4">
                                <c:if test="${product.discountPrice != null}">
                                    <div class="price-tag">
                                        <fmt:formatNumber value="${product.discountPrice}" type="currency"
                                            currencySymbol="₫" maxFractionDigits="0" />
                                    </div>
                                    <div class="text-muted text-decoration-line-through">
                                        <fmt:formatNumber value="${product.price}" type="currency" currencySymbol="₫"
                                            maxFractionDigits="0" />
                                    </div>
                                </c:if>
                                <c:if test="${product.discountPrice == null}">
                                    <div class="price-tag">
                                        <fmt:formatNumber value="${product.price}" type="currency" currencySymbol="₫"
                                            maxFractionDigits="0" />
                                    </div>
                                </c:if>
                            </div>

                            <p class="lead text-muted mb-5">${product.description}</p>

                            <form action="add-to-cart" method="get">
                                <input type="hidden" name="pid" value="${product.productId}">
                                <div class="d-flex gap-3 align-items-center">
                                    <label class="fw-bold">Số lượng:</label>
                                    <input type="number" name="quantity" class="form-control" value="1" min="1"
                                        style="width: 80px;">
                                    <button type="submit" class="btn btn-premium px-5">THÊM VÀO GIỎ HÀNG</button>
                                </div>
                            </form>

                            <div class="mt-5 pt-4 border-top">
                                <div class="row text-center text-muted">
                                    <div class="col-4"><i class="bi bi-truck fs-3 d-block mb-1"></i> Giao hàng nhanh
                                    </div>
                                    <div class="col-4"><i class="bi bi-shield-check fs-3 d-block mb-1"></i> Chính hãng
                                        100%</div>
                                    <div class="col-4"><i class="bi bi-arrow-counterclockwise fs-3 d-block mb-1"></i>
                                        Đổi trả 7 ngày</div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </body>

            </html>