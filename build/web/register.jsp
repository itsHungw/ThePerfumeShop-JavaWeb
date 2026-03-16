<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Đăng ký - The Perfume</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
            <style>
                body {
                    background: #1a1a1a;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    height: 100vh;
                }

                .login-card {
                    background: white;
                    padding: 40px;
                    border-radius: 20px;
                    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
                    width: 100%;
                    max-width: 450px;
                }

                .btn-premium {
                    background: #c5a059;
                    color: white;
                    border: none;
                }

                .btn-premium:hover {
                    background: #b4914f;
                    color: white;
                }
            </style>
        </head>

        <body>
            <div class="login-card">
                <h3 class="text-center mb-4" style="color: #c5a059;">TẠO TÀI KHOẢN MỚI</h3>

                <c:if test="${error != null}">
                    <div class="alert alert-danger small">${error}</div>
                </c:if>

                <form action="register" method="post">
                    <div class="mb-3">
                        <label class="form-label">Họ và Tên</label>
                        <input type="text" name="name" class="form-control" required placeholder="Nguyễn Văn A">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Tên đăng nhập mới</label>
                        <input type="text" name="user" class="form-control" required placeholder="Viết liền không dấu">
                    </div>
                    <div class="row mb-4">
                        <div class="col-6">
                            <label class="form-label">Password</label>
                            <input type="password" name="pass" class="form-control" required>
                        </div>
                        <div class="col-6">
                            <label class="form-label">Confirm Password</label>
                            <input type="password" name="repass" class="form-control" required>
                        </div>
                    </div>

                    <button type="submit" class="btn btn-premium w-100 py-2">ĐĂNG KÝ THÀNH VIÊN</button>
                </form>
                <div class="mt-4 text-center">
                    <p class="small text-muted mb-2">Đã có tài khoản? <a href="login" style="color: #c5a059;"
                            class="text-decoration-none fw-bold">Đăng nhập</a></p>
                    <a href="home" class="text-muted text-decoration-none small">← Quay lại trang chủ</a>
                </div>
            </div>
        </body>

        </html>