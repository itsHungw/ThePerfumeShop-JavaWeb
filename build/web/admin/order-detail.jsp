<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Sửa đơn hàng - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
</head>
<body class="bg-light">
    <jsp:include page="sidebar.jsp">
        <jsp:param name="active" value="order"/>
    </jsp:include>

    <div class="content">
        <div class="bg-white p-4 rounded-4 shadow-sm">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h2 class="fw-bold mb-0">Chi tiết Đơn hàng #${order.orderId}</h2>
                    <a href="order" class="btn btn-outline-secondary rounded-pill">Quay lại</a>
                </div>

                <div class="row g-4">
                    <div class="col-md-6">
                        <div class="border p-3 rounded-4">
                            <h5 class="fw-bold mb-3">Thông tin khách hàng</h5>
                            <p class="mb-1"><strong>Họ tên:</strong> ${order.fullName}</p>
                            <p class="mb-1"><strong>SĐT:</strong> ${order.phone}</p>
                            <p class="mb-1"><strong>Địa chỉ:</strong> ${order.address}</p>
                            <p class="mb-1"><strong>Ngày đặt:</strong> <fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm"/></p>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="border p-3 rounded-4">
                            <h5 class="fw-bold mb-3">Trạng thái & Ghi chú</h5>
                            <div class="mb-3">
                                <label class="fw-bold d-block mb-1">Cập nhật Trạng thái:</label>
                                <form action="order-status" method="post" class="d-flex gap-2">
                                    <input type="hidden" name="id" value="${order.orderId}">
                                    <select name="status" class="form-select rounded-pill">
                                        <option value="Chờ xử lý" ${order.status == 'Chờ xử lý' ? 'selected' : ''}>Chờ xử lý</option>
                                        <option value="Đã xác nhận" ${order.status == 'Đã xác nhận' ? 'selected' : ''}>Đã xác nhận</option>
                                        <option value="Đang giao" ${order.status == 'Đang giao' ? 'selected' : ''}>Đang giao</option>
                                        <option value="Đã giao" ${order.status == 'Đã giao' ? 'selected' : ''}>Đã giao</option>
                                        <option value="Đã hủy" ${order.status == 'Đã hủy' ? 'selected' : ''}>Đã hủy</option>
                                    </select>
                                    <button type="submit" class="btn btn-dark rounded-pill">Lưu</button>
                                </form>
                            </div>
                            <p class="mb-0"><strong>Ghi chú:</strong> ${order.note}</p>
                        </div>
                    </div>
                </div>

                <div class="mt-5">
                    <h5 class="fw-bold mb-3">Danh sách sản phẩm</h5>
                    <div class="table-responsive">
                        <table class="table table-bordered">
                            <thead class="table-light">
                                <tr>
                                    <th>Sản phẩm</th>
                                    <th class="text-center">Số lượng</th>
                                    <th class="text-end">Đơn giá</th>
                                    <th class="text-end">Thành tiền</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${order.details}" var="d">
                                    <tr>
                                        <td>
                                            <div class="d-flex align-items-center">
                                                <img src="../${d.product.image}" class="rounded me-2" style="width: 40px; height: 40px; object-fit: cover;">
                                                <span>${d.product.productName}</span>
                                            </div>
                                        </td>
                                        <td class="text-center">${d.quantity}</td>
                                        <td class="text-end"><fmt:formatNumber value="${d.price}" type="currency" currencySymbol="₫" maxFractionDigits="0" /></td>
                                        <td class="text-end fw-bold"><fmt:formatNumber value="${d.price * d.quantity}" type="currency" currencySymbol="₫" maxFractionDigits="0" /></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                            <tfoot>
                                <tr>
                                    <td colspan="3" class="text-end fw-bold">Tổng cộng:</td>
                                    <td class="text-end fw-bold text-danger fs-5"><fmt:formatNumber value="${order.totalAmount}" type="currency" currencySymbol="₫" maxFractionDigits="0" /></td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
