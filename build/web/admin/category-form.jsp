<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>${category != null ? 'Sửa' : 'Thêm'} danh mục - THE PERFUME</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light py-5">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card shadow-sm">
                    <div class="card-header bg-dark text-white p-3">
                        <h5 class="mb-0">${category != null ? 'CẬP NHẬT' : 'THÊM MỚI'} DANH MỤC</h5>
                    </div>
                    <div class="card-body p-4">
                        <form action="${category != null ? 'category-update' : 'category-add'}" method="post">
                            <c:if test="${category != null}">
                                <input type="hidden" name="id" value="${category.categoryId}">
                            </c:if>

                            <div class="mb-3">
                                <label class="form-label">Tên danh mục</label>
                                <input type="text" name="name" value="${category.categoryName}" class="form-control" required placeholder="Ví dụ: Nước hoa Unisex">
                            </div>

                            <!-- Chỉ hiện Trạng thái khi Cập nhật -->
                            <c:if test="${category != null}">
                                <div class="mb-4 form-check form-switch">
                                    <input class="form-check-input" type="checkbox" role="switch" name="status" id="flexSwitchCheckChecked" ${category.status ? 'checked' : ''}>
                                    <label class="form-check-label" for="flexSwitchCheckChecked">Đang hoạt động (Hiển thị cho khách)</label>
                                </div>
                            </c:if>

                            <div class="d-flex gap-2">
                                <button type="submit" class="btn btn-dark px-5">Lưu danh mục</button>
                                <a href="category" class="btn btn-outline-secondary">Hủy bỏ</a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
