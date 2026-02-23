<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>${sanPham.tenSanPham} - Linh Kiện Store</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        .product-image {
            width: 100%;
            height: 400px;
            object-fit: contain;
            background: #f8f9fa;
            border-radius: 10px;
            padding: 20px;
        }
        .price-tag {
            font-size: 2rem;
            font-weight:  bold;
            color: #dc3545;
        }
        .related-product-img {
            height: 150px;
            object-fit:  cover;
        }
    </style>
</head>
<body>

    <!-- NAVBAR -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
        <div class="container">
            <a class="navbar-brand" href="/">
                <i class="bi bi-lightning-charge"></i> LINH KIỆN STORE
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="/">
                            <i class="bi bi-house"></i> Trang chủ
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="/cart">
                            <i class="bi bi-cart"></i> Giỏ hàng
                        </a>
                    </li>
                    <c:if test="${nguoiDung != null}">
				        <li class="nav-item">
				            <a class="nav-link" href="/orders">
				                <i class="bi bi-list-ul"></i> Đơn hàng của tôi
				            </a>
				        </li>
				    </c:if>
                </ul>
                
                <div class="d-flex align-items-center">
                    <c:choose>
                        <c:when test="${nguoiDung != null}">
                            <span class="text-white me-3">
                                <i class="bi bi-person-circle"></i> 
                                Xin chào, <strong>${nguoiDung. tenNguoiDung}</strong>!  
                            </span>
                            <a href="/auth/logout" class="btn btn-sm btn-outline-light">
                                <i class="bi bi-box-arrow-right"></i> Đăng xuất
                            </a>
                        </c:when>
                        <c:otherwise>
                            <a href="/auth/login" class="btn btn-sm btn-outline-light me-2">
                                <i class="bi bi-box-arrow-in-right"></i> Đăng nhập
                            </a>
                            <a href="/auth/register" class="btn btn-sm btn-success">
                                <i class="bi bi-person-plus"></i> Đăng ký
                            </a>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </nav>

    <!-- BREADCRUMB -->
    <div class="container">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="/">Trang chủ</a></li>
                <li class="breadcrumb-item">
                    <a href="/? cateId=${sanPham.loaiSanPham.maLoaiSanPham}">
                        ${sanPham. loaiSanPham.tenLoaiSanPham}
                    </a>
                </li>
                <li class="breadcrumb-item active">${sanPham.tenSanPham}</li>
            </ol>
        </nav>
    </div>

    <!-- CHI TIẾT SẢN PHẨM -->
    <div class="container">
        <div class="row">
            
            <!-- CỘT TRÁI:  HÌNH ẢNH -->
            <div class="col-md-5 mb-4">
                <img src="/images/${sanPham.hinhAnh}" 
                     alt="${sanPham.tenSanPham}" 
                     class="product-image"
                     onerror="this.src='https://via.placeholder.com/400x400? text=No+Image'">
            </div>

            <!-- CỘT PHẢI:  THÔNG TIN -->
            <div class="col-md-7">
                <h2 class="mb-3">${sanPham.tenSanPham}</h2>
                
                <!-- GIÁ -->
                <div class="price-tag mb-3">
                    <fmt:formatNumber value="${sanPham.donGia}" type="number" groupingUsed="true"/> ₫
                </div>
                
                <!-- THÔNG TIN -->
                <table class="table table-borderless">
                    <tr>
                        <th width="150"><i class="bi bi-tag"></i> Loại sản phẩm: </th>
                        <td>
                            <a href="/? cateId=${sanPham. loaiSanPham.maLoaiSanPham}">
                                ${sanPham. loaiSanPham.tenLoaiSanPham}
                            </a>
                        </td>
                    </tr>
                    <tr>
                        <th><i class="bi bi-building"></i> Nhà sản xuất:</th>
                        <td>${sanPham.nhaSanXuat. tenNSX}</td>
                    </tr>
                    <tr>
                        <th><i class="bi bi-check-circle"></i> Tình trạng:</th>
                        <td><span class="badge bg-success">Còn hàng</span></td>
                    </tr>
                </table>

                <!-- MÔ TẢ -->
                <div class="mb-4">
                    <h5><i class="bi bi-info-circle"></i> Mô tả sản phẩm:</h5>
                    <p class="text-muted">
                        ${sanPham. moTa != null ? sanPham.moTa : 'Chưa có mô tả chi tiết'}
                    </p>
                </div>

                <!-- SỐ LƯỢNG VÀ NÚT MUA -->
                <form action="/cart/add" method="post">
                    <input type="hidden" name="maSanPham" value="${sanPham.maSanPham}">
                    
                    <div class="row mb-3">
                        <div class="col-md-3">
                            <label class="form-label">Số lượng:</label>
                            <input type="number" name="soLuong" class="form-control" 
                                   value="1" min="1" max="100">
                        </div>
                    </div>
                    
                    <div class="d-grid gap-2 d-md-flex">
                        <button type="submit" class="btn btn-primary btn-lg">
                            <i class="bi bi-cart-plus"></i> Thêm vào giỏ hàng
                        </button>
                        <button type="button" class="btn btn-outline-success btn-lg">
                            <i class="bi bi-credit-card"></i> Mua ngay
                        </button>
                    </div>
                </form>

                <!-- CHÍNH SÁCH -->
                <div class="mt-4">
                    <div class="alert alert-info">
                        <h6><i class="bi bi-shield-check"></i> Chính sách mua hàng:</h6>
                        <ul class="mb-0">
                            <li>✓ Bảo hành chính hãng</li>
                            <li>✓ Miễn phí vận chuyển đơn từ 500.000đ</li>
                            <li>✓ Đổi trả trong 7 ngày</li>
                            <li>✓ Hỗ trợ kỹ thuật 24/7</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>

        <hr class="my-5">

        <!-- SẢN PHẨM LIÊN QUAN -->
        <c:if test="${sanPhamLienQuan != null && sanPhamLienQuan. size() > 0}">
            <div class="mb-5">
                <h4 class="mb-4">
                    <i class="bi bi-grid"></i> Sản phẩm liên quan
                </h4>
                <div class="row">
                    <c:forEach var="sp" items="${sanPhamLienQuan}">
                        <div class="col-md-3 mb-3">
                            <div class="card h-100 shadow-sm">
                                <img src="/images/${sp.hinhAnh}" 
                                     class="card-img-top related-product-img" 
                                     alt="${sp.tenSanPham}"
                                     onerror="this.src='https://via.placeholder.com/200x150?text=No+Image'">
                                <div class="card-body">
                                    <h6 class="card-title">${sp.tenSanPham}</h6>
                                    <p class="card-text">
                                        <strong class="text-danger">
                                            <fmt:formatNumber value="${sp.donGia}" type="number" groupingUsed="true"/> ₫
                                        </strong>
                                    </p>
                                    <a href="/san-pham/${sp.maSanPham}" class="btn btn-sm btn-outline-primary w-100">
                                        <i class="bi bi-eye"></i> Xem chi tiết
                                    </a>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </c:if>
    </div>

    <!-- FOOTER -->
    <footer class="bg-dark text-white text-center py-4 mt-5">
        <div class="container">
            <p class="mb-0">
                <i class="bi bi-lightning-charge"></i> 
                &copy; 2026 Linh Kiện Điện Tử Store
            </p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle. min.js"></script>
</body>
</html>