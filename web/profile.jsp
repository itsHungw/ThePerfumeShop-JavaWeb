<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Hồ sơ cá nhân - THE PERFUME</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        .premium-btn { background-color: #c5a059; border-color: #c5a059; color: white; }
        .premium-btn:hover { background-color: #b39151; color: white; }
        .avatar-preview { width: 150px; height: 150px; object-fit: cover; border: 3px solid #c5a059; padding: 2px; }
    </style>
</head>
<body class="bg-light">
    <!-- Nút về Home nhỏ gọn -->
    <div class="container mt-4 mb-2">
        <a href="home" class="text-decoration-none text-dark"><i class="bi bi-arrow-left"></i> Quay lại Cửa hàng</a>
    </div>

    <div class="container py-4">
        <div class="row justify-content-center">
            <div class="col-md-8 col-lg-6">
                <div class="card shadow-sm border-0 rounded-4 overflow-hidden">
                    <div class="bg-dark text-white text-center py-4" style="border-bottom: 4px solid #c5a059;">
                        <h4 class="mb-0">HỒ SƠ CÁ NHÂN</h4>
                    </div>
                    <div class="card-body p-4 p-md-5">
                        <form action="profile-update" method="post" enctype="multipart/form-data">
                            
                            <!-- Ảnh Đại Diện (Avatar) -->
                            <div class="text-center mb-4">
                                <c:choose>
                                    <c:when test="${not empty profileUser.avatar}">
                                        <img src="${profileUser.avatar}" id="previewAvatar" class="avatar-preview rounded-circle shadow-sm mb-3">
                                    </c:when>
                                    <c:otherwise>
                                        <i class="bi bi-person-circle text-secondary" id="previewIcon" style="font-size: 8rem; color: #dee2e6;"></i>
                                        <img src="" id="previewAvatar" class="avatar-preview rounded-circle shadow-sm mb-3 d-none">
                                    </c:otherwise>
                                </c:choose>
                                
                                <div class="mt-2">
                                    <label for="avatarFile" class="btn btn-sm btn-outline-dark rounded-pill px-4">Đổi Ảnh Đại Diện</label>
                                    <input type="file" name="avatarFile" id="avatarFile" class="d-none" accept="image/*" onchange="previewImage(this);">
                                </div>
                            </div>
                            
                            <hr class="text-muted">

                            <!-- Thông tin -->
                            <div class="mb-3">
                                <label class="form-label fw-bold text-muted small text-uppercase">Tên đăng nhập</label>
                                <input type="text" class="form-control bg-light" value="${profileUser.username}" disabled>
                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-bold text-muted small text-uppercase">Họ và Tên</label>
                                <input type="text" name="name" class="form-control" value="${profileUser.fullName}" required>
                            </div>

                            <div class="mb-4">
                                <label class="form-label fw-bold text-muted small text-uppercase">Đổi Mật khẩu Mới</label>
                                <input type="password" name="password" class="form-control" placeholder="Để trống nếu không muốn đổi">
                            </div>

                            <div class="d-grid gap-2 text-center mt-5">
                                <button type="submit" class="btn premium-btn rounded-pill fw-bold py-2">LƯU CẬP NHẬT</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        function previewImage(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function(e) {
                    var preview = document.getElementById('previewAvatar');
                    var icon = document.getElementById('previewIcon');
                    if (icon) icon.classList.add('d-none');
                    preview.src = e.target.result;
                    preview.classList.remove('d-none');
                };
                reader.readAsDataURL(input.files[0]);
            }
        }
    </script>
</body>
</html>
