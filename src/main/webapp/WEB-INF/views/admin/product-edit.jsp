<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sửa sản phẩm - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        body {
            margin: 0;
            padding:  0;
        }
        .sidebar {
            min-height: 100vh;
            background:  linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        .sidebar .nav-link {
            color:  white ! important;
            padding: 1rem 1.5rem;
            transition: all 0.3s;
            font-weight: 500;
        }
        .sidebar .nav-link:hover,
        .sidebar .nav-link.active {
            color: white !important;
            background: rgba(255,255,255,0.2);
            border-left: 4px solid white;
        }
        .sidebar .nav-link i {
            color: white !important;
            margin-right: 10px;
        }
        .image-preview {
            max-width: 200px;
            max-height: 200px;
            margin-top: 10px;
        }
    </style>
</head>
<body>

<div class="container-fluid">
    <div class="row">
        
        <!-- SIDEBAR -->
        <div class="col-md-2 px-0 sidebar">
            <div class="text-center py-4 text-white">
                <i class="bi bi-shield-check fs-1"></i>
                <h4 class="mt-2">ADMIN PANEL</h4>
                <small>${admin.tenAdmin}</small>
            </div>
            
            <nav class="nav flex-column">
                <a class="nav-link" href="/admin">
                    <i class="bi bi-speedometer2"></i> Dashboard
                </a>
                <a class="nav-link active" href="/admin/products">
                    <i class="bi bi-box-seam"></i> Quản lý sản phẩm
                </a>
                <a class="nav-link" href="/admin/orders">
                    <i class="bi bi-receipt"></i> Quản lý đơn hàng
                </a>
                <a class="nav-link" href="/admin/users">
                    <i class="bi bi-people"></i> Quản lý người dùng
                </a>
                <hr class="bg-white mx-3" style="opacity: 0.3;">
                <a class="nav-link" href="/">
                    <i class="bi bi-house"></i> Về trang chủ
                </a>
                <a class="nav-link" href="/admin/auth/logout">
                    <i class="bi bi-box-arrow-right"></i> Đăng xuất
                </a>
            </nav>
        </div>

        <!-- MAIN CONTENT -->
        <div class="col-md-10 p-4">
            
            <!-- HEADER -->
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2>
                    <i class="bi bi-pencil"></i> Sửa sản phẩm #${sanPham.maSanPham}
                </h2>
                <a href="/admin/products" class="btn btn-secondary">
                    <i class="bi bi-arrow-left"></i> Quay lại
                </a>
            </div>

            <!-- ERROR -->
            <c:if test="${error != null}">
                <div class="alert alert-danger alert-dismissible fade show">
                    <i class="bi bi-exclamation-triangle"></i> ${error}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <!-- FORM -->
            <div class="card">
                <div class="card-header bg-warning">
                    <h5 class="mb-0"><i class="bi bi-pencil"></i> Thông tin sản phẩm</h5>
                </div>
                <div class="card-body">
                    <form action="/admin/products/edit/${sanPham.maSanPham}" method="post" 
                          enctype="multipart/form-data" onsubmit="return validateForm()">
                        
                        <div class="row">
                            <!-- TÊN SẢN PHẨM -->
                            <div class="col-md-12 mb-3">
                                <label class="form-label">
                                    <i class="bi bi-tag"></i> Tên sản phẩm 
                                    <span class="text-danger">*</span>
                                </label>
                                <input type="text" name="tenSanPham" class="form-control" 
                                       value="${sanPham. tenSanPham}" required>
                            </div>

                            <!-- ĐƠN GIÁ -->
                            <div class="col-md-6 mb-3">
                                <label class="form-label">
                                    <i class="bi bi-cash"></i> Đơn giá 
                                    <span class="text-danger">*</span>
                                </label>
                                <input type="number" name="donGia" class="form-control" 
                                       value="${sanPham.donGia}" min="0" required>
                            </div>

                            <!-- LOẠI SẢN PHẨM -->
							<div class="col-md-6 mb-3">
							    <label class="form-label">
							        <i class="bi bi-folder"></i> Loại sản phẩm 
							        <span class="text-danger">*</span>
							    </label>
							    <select name="maLoaiSanPham" class="form-select" required>
							        <option value="">-- Chọn loại --</option>
							        <c:forEach var="category" items="${categories}">
							            <option value="${category.maLoaiSanPham}" 
							                    ${sanPham. loaiSanPham != null && category.maLoaiSanPham == sanPham.loaiSanPham. maLoaiSanPham ?  'selected' : ''}>
							                ${category.tenLoaiSanPham}
							            </option>
							        </c:forEach>
							    </select>
							    <small class="text-muted">
							        Chưa có loại phù hợp? 
							        <a href="/admin/categories/add" target="_blank">Thêm loại mới</a>
							    </small>
							</div>

                            <!-- NHÀ SẢN XUẤT -->
							<div class="col-md-6 mb-3">
							    <label class="form-label">
							        <i class="bi bi-building"></i> Nhà sản xuất 
							        <span class="text-danger">*</span>
							    </label>
							    <select name="maNSX" class="form-select" required>
							        <option value="">-- Chọn NSX --</option>
							        <c:forEach var="manufacturer" items="${manufacturers}">
							            <option value="${manufacturer.maNSX}" 
							                    ${sanPham.nhaSanXuat != null && manufacturer.maNSX == sanPham.nhaSanXuat.maNSX ?  'selected' : ''}>
							                ${manufacturer.tenNSX}
							            </option>
							        </c:forEach>
							    </select>
							    <small class="text-muted">
							        Chưa có NSX phù hợp? 
							        <a href="/admin/manufacturers/add" target="_blank">Thêm NSX mới</a>
							    </small>
							</div>

                            <!-- HÌNH ẢNH -->
                            <div class="col-md-6 mb-3">
                                <label class="form-label">
                                    <i class="bi bi-image"></i> Hình ảnh
                                </label>
                                <input type="file" name="hinhAnh" class="form-control" 
                                       accept="image/*" onchange="previewImage(event)">
                                <small class="text-muted">Để trống nếu không muốn đổi ảnh</small>
                                
                                <!-- Current Image -->
                                <c:if test="${sanPham. hinhAnh != null}">
                                    <div class="mt-2">
                                        <label class="d-block">Ảnh hiện tại:</label>
                                        <img src="/api/images/${sanPham.hinhAnh}" 
                                             id="currentImage"
                                             class="image-preview img-thumbnail" 
                                             alt="${sanPham.tenSanPham}"
                                             onerror="this.src='https://via.placeholder.com/200x200? text=No+Image'">
                                    </div>
                                </c:if>
                                
                                <!-- New Image Preview -->
                                <img id="imagePreview" class="image-preview img-thumbnail mt-2" 
                                     style="display:  none;" alt="Preview">
                            </div>

                            <!-- MÔ TẢ -->
                            <div class="col-md-12 mb-3">
                                <label class="form-label">
                                    <i class="bi bi-text-left"></i> Mô tả
                                </label>
                                <textarea name="moTa" class="form-control" rows="4">${sanPham.moTa}</textarea>
                            </div>
                        </div>

                        <!-- BUTTONS -->
                        <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                            <a href="/admin/products" class="btn btn-secondary">
                                <i class="bi bi-x-circle"></i> Hủy
                            </a>
                            <button type="submit" class="btn btn-warning">
                                <i class="bi bi-check-circle"></i> Cập nhật
                            </button>
                        </div>

                    </form>
                </div>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Preview new image
    function previewImage(event) {
        const preview = document.getElementById('imagePreview');
        const currentImage = document.getElementById('currentImage');
        const file = event.target.files[0];
        
        if (file) {
            const reader = new FileReader();
            reader. onload = function(e) {
                preview.src = e. target.result;
                preview. style.display = 'block';
                if (currentImage) {
                    currentImage.style.display = 'none';
                }
            }
            reader.readAsDataURL(file);
        }
    }

    // Validate form
    function validateForm() {
        const tenSanPham = document.querySelector('input[name="tenSanPham"]').value;
        const donGia = document.querySelector('input[name="donGia"]').value;

        if (!tenSanPham. trim()) {
            alert('❌ Vui lòng nhập tên sản phẩm!');
            return false;
        }

        if (!donGia || donGia <= 0) {
            alert('❌ Vui lòng nhập đơn giá hợp lệ!');
            return false;
        }

        return confirm('Xác nhận cập nhật sản phẩm?');
    }
</script>
</body>
</html>