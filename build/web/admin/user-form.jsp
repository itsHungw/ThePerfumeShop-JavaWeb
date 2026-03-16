<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Cập nhật Người dùng - THE PERFUME</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light py-5">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card shadow-sm">
                    <div class="card-header bg-dark text-white p-3">
                        <h5 class="mb-0">CẬP NHẬT NGƯỜI DÙNG: ${userUpdate.username}</h5>
                    </div>
                    <div class="card-body p-4">
                        <form action="user-update" method="post" enctype="multipart/form-data">
                            <input type="hidden" name="id" value="${userUpdate.userId}">

                            <div class="mb-3 text-center">
                                <c:choose>
                                    <c:when test="${not empty userUpdate.avatar}">
                                        <img src="../${userUpdate.avatar}" id="previewAvatar" class="rounded-circle mb-2" style="width: 100px; height: 100px; object-fit: cover;">
                                    </c:when>
                                    <c:otherwise>
                                        <i class="bi bi-person-circle text-secondary" id="previewIcon" style="font-size: 5rem;"></i>
                                        <img src="" id="previewAvatar" class="rounded-circle mb-2 d-none" style="width: 100px; height: 100px; object-fit: cover;">
                                    </c:otherwise>
                                </c:choose>
                                <input type="file" name="avatarFile" id="avatarFile" class="form-control mt-2" accept="image/*" onchange="previewImage(this);">
                                <small class="text-muted">Chọn ảnh mới để thay đổi Avatar.</small>
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Tên đăng nhập (Username)</label>
                                <input type="text" value="${userUpdate.username}" class="form-control" disabled>
                                <small class="text-muted">Không thể thay đổi Username.</small>
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Họ và Tên</label>
                                <input type="text" name="name" value="${userUpdate.fullName}" class="form-control" required>
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Đổi mật khẩu mới (Tùy chọn)</label>
                                <input type="text" name="password" class="form-control" placeholder="Để trống nếu không đổi">
                            </div>

                            <div class="mb-4">
                                <label class="form-label">Quyền hạn (Role)</label>
                                <select name="role" class="form-select">
                                    <option value="Customer" ${userUpdate.role == 'Customer' ? 'selected' : ''}>Khách hàng (Customer)</option>
                                    <option value="Admin" ${userUpdate.role == 'Admin' ? 'selected' : ''}>Quản lý (Admin)</option>
                                </select>
                            </div>

                            <div class="d-flex gap-2">
                                <button type="submit" class="btn btn-dark px-5">Lưu thay đổi</button>
                                <a href="user" class="btn btn-outline-secondary">Hủy bỏ</a>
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
