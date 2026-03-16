<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Đăng nhập - The Perfume</title>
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
                    max-width: 400px;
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
                <h3 class="text-center mb-4" style="color: #c5a059;">ĐĂNG NHẬP</h3>

                <c:if test="${param.error == 'multi_login'}">
                    <div class="alert alert-warning small">Tài khoản này vừa được đăng nhập ở một trình duyệt khác!
                    </div>
                </c:if>
                <c:if test="${error != null}">
                    <div class="alert alert-danger small">${error}</div>
                </c:if>

                <form action="login" method="post">
                    <div class="mb-3">
                        <label class="form-label">Tài khoản</label>
                        <input type="text" name="user" class="form-control" required>
                    </div>
                    <div class="mb-4">
                        <label class="form-label">Mật khẩu</label>
                        <input type="password" name="pass" class="form-control" required>
                    </div>
                    <button type="submit" class="btn btn-premium w-100 py-2">VÀO CỬA HÀNG</button>
                </form>
                <div class="mt-4 text-center">
                    <p class="small text-muted mb-2">Chưa có tài khoản? <a href="register" style="color: #c5a059;" class="text-decoration-none fw-bold">Đăng ký ngay</a></p>
                    <a href="home" class="text-muted text-decoration-none small">← Quay lại trang chủ</a>
                </div>
            </div>
        </body>

        </html>