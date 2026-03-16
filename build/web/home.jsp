<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
            <!DOCTYPE html>
            <html>

            <head>
    <title>Premium Perfume Store</title>
    <jsp:include page="common_head.jsp" />
    <style>
        .filter-sidebar { background: white; border-radius: 15px; padding: 20px; box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05); }
        .product-card { border: none; border-radius: 15px; transition: 0.3s; overflow: hidden; height: 100%; }
        .product-card:hover { transform: translateY(-5px); box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1); }
        .product-img { height: 250px; object-fit: cover; }
        .badge-discount { background: #ff4757; position: absolute; top: 10px; right: 10px; }
        .segment-info { background: rgba(197, 160, 89, 0.1); color: var(--premium-gold); padding: 5px 15px; border-radius: 20px; font-size: 0.8rem; }
    </style>
</head>

            <body>
                <!-- Header -->
                <jsp:include page="header.jsp" />

                <!-- Hero Slider -->
                <div id="heroCarousel" class="carousel slide hero-slider mb-5" data-bs-ride="carousel">
                    <div class="carousel-indicators">
                        <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="0" class="active"></button>
                        <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="1"></button>
                        <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="2"></button>
                    </div>
                    <div class="carousel-inner">
                        <div class="carousel-item active" style="background-image: url('images/slider/slider1.jpg');">
                            <div class="carousel-caption d-none d-md-block">
                                <h3>Exclusive Collection</h3>
                                <h2>Luxury Fragrance</h2>
                                <p>Discover our new arrivals and find your perfect scent.</p>
                                <a href="#product-list" class="btn btn-premium">Shop Now</a>
                            </div>
                        </div>
                        <div class="carousel-item" style="background-image: url('images/slider/slider2.jpg');">
                            <div class="carousel-caption d-none d-md-block">
                                <h3>New Arrivals</h3>
                                <h2>Premium Scent</h2>
                                <p>The best quality perfumes from top brands around the world.</p>
                                <a href="#product-list" class="btn btn-premium">Shop Now</a>
                            </div>
                        </div>
                        <div class="carousel-item" style="background-image: url('images/slider/slider3.jpg');">
                            <div class="carousel-caption d-none d-md-block">
                                <h3>Limited Edition</h3>
                                <h2>Summer Vibe</h2>
                                <p>Fresh and elegant scents for the perfect summer days.</p>
                                <a href="#product-list" class="btn btn-premium">Shop Now</a>
                            </div>
                        </div>
                    </div>
                    <button class="carousel-control-prev" type="button" data-bs-target="#heroCarousel" data-bs-slide="prev">
                        <span class="carousel-control-prev-icon"></span>
                    </button>
                    <button class="carousel-control-next" type="button" data-bs-target="#heroCarousel" data-bs-slide="next">
                        <span class="carousel-control-next-icon"></span>
                    </button>
                </div>

                <!-- Sale Up Banners -->
                <div class="container mb-5">
                    <div class="row">
                        <div class="col-lg-4 col-md-6">
                            <div class="single-banner">
                                <img src="images/banner/banner1.jpg" alt="Sale 50%">
                                <div class="banner-content">
                                    <h3>Sale up to</h3>
                                    <h2>50%</h2>
                                    <p>Perfume & Body Spray</p>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-4 col-md-6">
                            <div class="single-banner">
                                <img src="images/banner/banner2.jpg" alt="Sale 70%">
                                <div class="banner-content">
                                    <h3>Sale up to</h3>
                                    <h2>70%</h2>
                                    <p>Luxury Deodorants</p>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-4 col-md-12">
                            <div class="single-banner">
                                <img src="images/banner/banner3.jpg" alt="Sale 30%">
                                <div class="banner-content">
                                    <h3>Sale up to</h3>
                                    <h2>30%</h2>
                                    <p>Premium Cologne</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="container" id="product-list">
                    <div class="row">
                        <!-- Sidebar Filter -->
                        <div class="col-lg-3 mb-4">
                            <form action="home" method="get" class="filter-sidebar">
                                <h5 class="mb-4">Bộ lọc sản phẩm</h5>
                                <div class="mb-3">
                                    <label class="form-label">Tìm kiếm</label>
                                    <input type="text" name="search" value="${search}" class="form-control"
                                        placeholder="Tên sản phẩm...">
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Danh mục</label>
                                    <select name="categoryId" class="form-select">
                                        <option value="">Tất cả</option>
                                        <c:forEach items="${categories}" var="c">
                                            <option value="${c.categoryId}" ${categoryId==c.categoryId ? 'selected'
                                                :''}>${c.categoryName}</option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Khoảng giá</label>
                                    <div class="d-flex gap-2">
                                        <input type="number" name="minPrice" value="${minPrice}" placeholder="Từ"
                                            class="form-control">
                                        <input type="number" name="maxPrice" value="${maxPrice}" placeholder="Đến"
                                            class="form-control">
                                    </div>
                                </div>
                                <div class="mb-3 form-check">
                                    <input type="checkbox" name="isDiscount" value="true" class="form-check-input"
                                        ${isDiscount ? 'checked' :''}>
                                    <label class="form-check-label">Đang giảm giá</label>
                                </div>
                                <div class="mb-4">
                                    <label class="form-label">Sắp xếp</label>
                                    <select name="sortBy" class="form-select">
                                        <option value="id_desc" ${sortBy=='id_desc' ?'selected':''}>Mới nhất</option>
                                        <option value="price_asc" ${sortBy=='price_asc' ?'selected':''}>Giá tăng dần
                                        </option>
                                        <option value="price_desc" ${sortBy=='price_desc' ?'selected':''}>Giá giảm dần
                                        </option>
                                    </select>
                                </div>
                                <button type="submit" class="btn btn-premium w-100">Áp dụng bộ lọc</button>
                            </form>
                        </div>

                        <!-- Product Grid -->
                        <div class="col-lg-9">
                            <div class="row row-cols-1 row-cols-md-3 g-4">
                                <c:forEach items="${products}" var="p">
                                    <div class="col">
                                        <div class="card product-card h-100">
                                            <c:if test="${p.discountPrice != null}">
                                                <span class="badge badge-discount p-2">GIẢM GIÁ</span>
                                            </c:if>
                                            <a href="product-detail?id=${p.productId}">
                                                <img src="${p.image}" class="card-img-top product-img"
                                                    alt="${p.productName}">
                                            </a>
                                            <div class="card-body">
                                                <h5 class="card-title text-truncate">${p.productName}</h5>
                                                <div class="mb-2">
                                                    <c:if test="${p.discountPrice != null}">
                                                        <span class="text-danger fw-bold">
                                                            <fmt:formatNumber value="${p.discountPrice}" type="currency"
                                                                currencySymbol="₫" maxFractionDigits="0" />
                                                        </span>
                                                        <small class="text-muted text-decoration-line-through">
                                                            <fmt:formatNumber value="${p.price}" type="currency"
                                                                currencySymbol="₫" maxFractionDigits="0" />
                                                        </small>
                                                    </c:if>
                                                    <c:if test="${p.discountPrice == null}">
                                                        <span class="fw-bold">
                                                            <fmt:formatNumber value="${p.price}" type="currency"
                                                                currencySymbol="₫" maxFractionDigits="0" />
                                                        </span>
                                                    </c:if>
                                                </div>
                                                <div class="d-flex gap-2">
                                                    <a href="product-detail?id=${p.productId}"
                                                        class="btn btn-outline-secondary w-50 btn-sm">Chi tiết</a>
                                                    <a href="add-to-cart?pid=${p.productId}&quantity=1"
                                                        class="btn btn-premium w-50 btn-sm">Mua ngay</a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>

                            <!-- Bắt đầu Phân Trang -->
                            <c:if test="${totalPages > 1}">
                                <nav class="mt-5 mb-3 w-100">
                                    <ul class="pagination justify-content-center">
                                        <c:forEach begin="1" end="${totalPages}" var="i">
                                            <li class="page-item ${pageIndex == i ? 'active' : ''}">
                                                <a class="page-link"
                                                    href="home?search=${search}&categoryId=${categoryId}&minPrice=${minPrice}&maxPrice=${maxPrice}&isDiscount=${isDiscount}&sortBy=${sortBy}&page=${i}">${i}</a>
                                            </li>
                                        </c:forEach>
                                    </ul>
                                </nav>
                            </c:if>
                            <!-- Kết thúc Phân Trang -->
                        </div>
                    </div>
                </div>
                <jsp:include page="footer.jsp" />
            </body>

            </html>