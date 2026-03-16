<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Đặt hàng thành công - THE PERFUME</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
</head>
<body class="bg-light">
    <jsp:include page="header.jsp" />

    <div class="container py-5 text-center">
        <div class="card shadow-sm border-0 p-5 rounded-4 mx-auto" style="max-width: 600px;">
            <i class="bi bi-check-circle-fill text-success" style="font-size: 5rem;"></i>
            <h1 class="mt-4 fw-bold">ĐẶT HÀNG THÀNH CÔNG!</h1>
            <p class="text-muted lead mt-3">Cảm ơn bạn đã tin tưởng THE PERFUME. Đơn hàng của bạn đang được xử lý và sẽ sớm được giao đến bạn.</p>
            
            <div class="mt-5 d-flex gap-3 justify-content-center">
                <a href="home" class="btn btn-dark rounded-pill px-4 py-2">Tiếp tục mua sắm</a>
                <a href="my-orders" class="btn btn-outline-dark rounded-pill px-4 py-2">Xem đơn hàng của tôi</a>
            </div>
        </div>
    </div>

    <jsp:include page="footer.jsp" />
</body>
</html>
