<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <nav class="navbar navbar-expand-lg navbar-dark mb-4 shadow-sm sticky-top">
            <div class="container">
                <a class="navbar-brand d-flex align-items-center" href="home">
                    <i class="bi bi-gem me-2"></i>THE PERFUME
                </a>

                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>

                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav me-auto">
                        <li class="nav-item"><a class="nav-link" href="home">Cửa hàng</a></li>
                    </ul>

                    <div class="d-flex align-items-center">
                        <c:if test="${user != null}">
                            <a href="cart" class="text-white me-4 text-decoration-none position-relative">
                                <i class="bi bi-cart3 fs-5"></i>
                                <span
                                    class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger"
                                    style="font-size: 0.6rem;">
                                    <!-- Bạn có thể thêm biến cartCount vào session để hiển thị -->
                                    ${sessionScope.cartCount != null ? sessionScope.cartCount : '0'}
                                </span>
                            </a>

                            <span class="segment-info me-3 d-none d-md-inline-block">
                                <i class="bi bi-person-badge"></i> Hạng: ${sessionScope.userSegment != null ?
                                sessionScope.userSegment : 'Standard'}
                            </span>

                            <div class="dropdown">
                                <button
                                    class="btn btn-link text-white dropdown-toggle d-flex align-items-center text-decoration-none p-0"
                                    type="button" id="userDropdownMenu" data-bs-toggle="dropdown" aria-expanded="false">
                                    <c:choose>
                                        <c:when test="${not empty user.avatar}">
                                            <img src="${user.avatar.startsWith('http') ? user.avatar : pageContext.request.contextPath.concat('/').concat(user.avatar)}"
                                                alt="Avatar" class="rounded-circle border border-2 border-warning me-2"
                                                style="width: 32px; height: 32px; object-fit: cover;">
                                        </c:when>
                                        <c:otherwise>
                                            <i class="bi bi-person-circle fs-4 me-2"></i>
                                        </c:otherwise>
                                    </c:choose>
                                    <span class="d-none d-sm-inline">${user.fullName}</span>
                                </button>
                                <ul class="dropdown-menu dropdown-menu-end shadow-lg border-0 mt-2"
                                    aria-labelledby="userDropdownMenu">
                                    <li class="px-3 py-2 border-bottom d-sm-none">
                                        <small class="text-muted d-block text-uppercase fw-bold"
                                            style="font-size: 0.65rem;">Xin chào,</small>
                                        <span class="fw-bold text-dark">${user.fullName}</span>
                                    </li>
                                    <li><a class="dropdown-item py-2" href="profile"><i
                                                class="bi bi-person-gear me-3"></i>Hồ sơ cá nhân</a></li>
                                    <c:if test="${user.role == 'Customer'}">
                                        <li><a class="dropdown-item py-2" href="my-orders"><i
                                                    class="bi bi-box-seam me-3"></i>Đơn hàng của tôi</a></li>
                                    </c:if>
                                    <c:if test="${user.role == 'Admin'}">
                                        <li><a class="dropdown-item py-2" href="admin"><i
                                                    class="bi bi-speedometer2 me-3"></i>Admin Dashboard</a></li>
                                    </c:if>
                                    <li>
                                        <hr class="dropdown-divider">
                                    </li>
                                    <li><a class="dropdown-item py-2 text-danger" href="logout"><i
                                                class="bi bi-box-arrow-right me-3"></i>Đăng xuất</a></li>
                                </ul>
                            </div>
                        </c:if>
                        <c:if test="${user == null}">
                            <a href="login" class="btn btn-outline-light btn-sm rounded-pill px-4 me-2">Đăng nhập</a>
                            <a href="register" class="btn btn-premium btn-sm rounded-pill px-4">Đăng ký</a>
                        </c:if>
                    </div>
                </div>
            </div>
        </nav>

        <!-- Bootstrap JS (Thêm vào đây để đảm bảo mọi trang dùng Header đều hoạt động) -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>