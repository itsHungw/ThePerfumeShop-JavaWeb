<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>${product != null ? 'Sửa' : 'Thêm'} sản phẩm - THE PERFUME</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        </head>

        <body class="bg-light py-5">
            <div class="container">
                <div class="row justify-content-center">
                    <div class="col-md-8">
                        <div class="card shadow-sm">
                            <div class="card-header bg-dark text-white p-3">
                                <h5 class="mb-0">${product != null ? 'CẬP NHẬT' : 'THÊM MỚI'} SẢN PHẨM</h5>
                            </div>
                            <div class="card-body p-4">
                                <form action="${product != null ? 'update' : 'add'}" method="post"
                                    enctype="multipart/form-data">
                                    <c:if test="${product != null}">
                                        <input type="hidden" name="id" value="${product.productId}">
                                        <!-- Lưu ảnh cũ -->
                                        <input type="hidden" name="currentImage" value="${product.image}">
                                    </c:if>

                                    <div class="mb-3">
                                        <label class="form-label">Tên sản phẩm</label>
                                        <input type="text" name="name" value="${product.productName}"
                                            class="form-control" required>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-6 mb-3">
                                            <label class="form-label">Giá gốc (₫)</label>
                                            <input type="number" name="price" value="${product.price}"
                                                class="form-control" required>
                                        </div>
                                        <div class="col-md-6 mb-3">
                                            <label class="form-label">Giá khuyến mãi (để trống nếu không giảm)</label>
                                            <input type="number" name="discountPrice" value="${product.discountPrice}"
                                                class="form-control">
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        <label class="form-label">Danh mục</label>
                                        <select name="categoryId" class="form-select" required>
                                            <c:forEach items="${categories}" var="c">
                                                <option value="${c.categoryId}" ${product.categoryId==c.categoryId
                                                    ? 'selected' : '' }>${c.categoryName}</option>
                                            </c:forEach>
                                        </select>
                                    </div>

                                    <div class="mb-3">
                                        <label class="form-label">Hình ảnh sản phẩm (Upload từ máy tính)</label>
                                        <c:if test="${product != null && product.image != null}">
                                            <div class="mb-2">
                                                <img src="../${product.image}" alt="Ảnh cũ" width="100"
                                                    class="img-thumbnail">
                                                <small class="text-muted d-block">Ảnh hiện tại: ${product.image}</small>
                                            </div>
                                            <label class="form-label text-muted"><small><i>Chọn file mới nếu muốn thay
                                                        ảnh (để trống sẽ giữ nguyên):</i></small></label>
                                        </c:if>
                                        <input type="file" name="imageFile" class="form-control" accept="image/*"
                                            ${product==null ? 'required' : '' }>
                                    </div>

                                    <div class="mb-4">
                                        <label class="form-label">Mô tả chi tiết</label>
                                        <textarea name="description" class="form-control"
                                            rows="5">${product.description}</textarea>
                                    </div>

                                    <div class="d-flex gap-2">
                                        <button type="submit" class="btn btn-dark px-5">Lưu sản phẩm</button>
                                        <a href="product" class="btn btn-outline-secondary">Hủy bỏ</a>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </body>

        </html>