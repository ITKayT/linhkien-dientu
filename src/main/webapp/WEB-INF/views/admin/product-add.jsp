<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Thêm sản phẩm - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        .sidebar {
            min-height: 100vh;
            background:  linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        .sidebar .nav-link {
            color:  white !important;
            padding:  1rem 1.5rem;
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
            color: white ! important;
            margin-right:  10px;
        }
        .image-preview {
            max-width: 200px;
            max-height: 200px;
            margin-top: 10px;
            display: none;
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
                    <i class="bi bi-plus-circle"></i> Thêm sản phẩm mới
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
                <div class="card-header bg-primary text-white">
                    <h5 class="mb-0"><i class="bi bi-pencil"></i> Thông tin sản phẩm</h5>
                </div>
                <div class="card-body">
                    <form action="/admin/products/add" method="post" enctype="multipart/form-data" onsubmit="return validateForm()">
                        
                        <div class="row">
                            <!-- TÊN SẢN PHẨM -->
                            <div class="col-md-12 mb-3">
                                <label class="form-label">
                                    <i class="bi bi-tag"></i> Tên sản phẩm 
                                    <span class="text-danger">*</span>
                                </label>
                                <input type="text" name="tenSanPham" class="form-control" 
                                       placeholder="Nhập tên sản phẩm" required>
                            </div>

                            <!-- ĐƠN GIÁ -->
                            <div class="col-md-6 mb-3">
                                <label class="form-label">
                                    <i class="bi bi-cash"></i> Đơn giá 
                                    <span class="text-danger">*</span>
                                </label>
                                <input type="number" name="donGia" class="form-control" 
                                       placeholder="0" min="0" required>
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
							            <option value="${category.maLoaiSanPham}">${category.tenLoaiSanPham}</option>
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
							            <option value="${manufacturer.maNSX}">${manufacturer.tenNSX}</option>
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
                                <img id="imagePreview" class="image-preview img-thumbnail" alt="Preview">
                            </div>

                            <!-- MÔ TẢ -->
                            <div class="col-md-12 mb-3">
                                <label class="form-label">
                                    <i class="bi bi-text-left"></i> Mô tả
                                </label>
                                <textarea name="moTa" class="form-control" rows="4" 
                                          placeholder="Nhập mô tả sản phẩm... "></textarea>
                            </div>
                        </div>

                        <!-- BUTTONS -->
                        <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                            <a href="/admin/products" class="btn btn-secondary">
                                <i class="bi bi-x-circle"></i> Hủy
                            </a>
                            <button type="submit" class="btn btn-primary">
                                <i class="bi bi-check-circle"></i> Thêm sản phẩm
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
    // Preview image
    function previewImage(event) {
        const preview = document.getElementById('imagePreview');
        const file = event. target.files[0];
        
        if (file) {
            const reader = new FileReader();
            reader.onload = function(e) {
                preview. src = e.target.result;
                preview.style.display = 'block';
            }
            reader.readAsDataURL(file);
        }
    }

    // Validate form
    function validateForm() {
        const tenSanPham = document.querySelector('input[name="tenSanPham"]').value;
        const donGia = document.querySelector('input[name="donGia"]').value;
        const maLoaiSanPham = document. querySelector('select[name="maLoaiSanPham"]').value;
        const maNSX = document.querySelector('select[name="maNSX"]').value;

        if (!tenSanPham. trim()) {
            alert('❌ Vui lòng nhập tên sản phẩm! ');
            return false;
        }

        if (!donGia || donGia <= 0) {
            alert('❌ Vui lòng nhập đơn giá hợp lệ!');
            return false;
        }

        if (!maLoaiSanPham) {
            alert('❌ Vui lòng chọn loại sản phẩm!');
            return false;
        }

        if (!maNSX) {
            alert('❌ Vui lòng chọn nhà sản xuất!');
            return false;
        }

        return confirm('Xác nhận thêm sản phẩm?');
    }
</script>
</body>
</html>