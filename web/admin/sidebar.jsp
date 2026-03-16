<%@page contentType="text/html" pageEncoding="UTF-8"%>
<style>
    .sidebar { height: 100vh; background: #212529; color: white; padding-top: 20px; position: fixed; width: 260px; z-index: 1000; }
    .content { margin-left: 260px; padding: 30px; width: calc(100% - 260px); }
    .nav-link:hover { color: #c5a059; padding-left: 10px; }
    .nav-link.active { color: white; background: #c5a059; border-radius: 8px; font-weight: bold; }
    .product-img { width: 50px; height: 50px; object-fit: cover; border-radius: 8px; border: 1px solid #dee2e6; }
    .avatar-mini { width: 35px; height: 35px; object-fit: cover; border-radius: 50%; }
</style>
<div class="sidebar">
    <div class="container">
        <h4 class="text-center mb-4" style="color: #c5a059;">ADMIN PANEL</h4>
        <nav class="nav flex-column gap-2">
            <a class="nav-link ${param.active == 'product' ? 'active' : ''}" href="product"><i class="bi bi-box me-2"></i> Sản phẩm</a>
            <a class="nav-link ${param.active == 'category' ? 'active' : ''}" href="category"><i class="bi bi-tags me-2"></i> Danh mục</a>
            <a class="nav-link ${param.active == 'user' ? 'active' : ''}" href="user"><i class="bi bi-people me-2"></i> Người dùng</a>
            <a class="nav-link ${param.active == 'order' ? 'active' : ''}" href="order"><i class="bi bi-cart-check me-2"></i> Đơn hàng</a>
            <a class="nav-link" href="../home"><i class="bi bi-shop me-2"></i> Ra cửa hàng</a>
            <hr>
            <a class="nav-link text-danger" href="../logout"><i class="bi bi-box-arrow-left me-2"></i> Thoát</a>
        </nav>
    </div>
</div>
