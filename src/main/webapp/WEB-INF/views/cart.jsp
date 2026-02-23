<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Giỏ hàng - Linh Kiện Store</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        .cart-img {
            width: 80px;
            height: 80px;
            object-fit:  cover;
        }
        . quantity-input {
            width: 80px;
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
                        <a class="nav-link active" href="/cart">
                            <i class="bi bi-cart"></i> Giỏ hàng
                            <c:if test="${soLuongSanPham > 0}">
                                <span class="badge bg-danger">${soLuongSanPham}</span>
                            </c:if>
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
                                Xin chào, <strong>${nguoiDung.tenNguoiDung}</strong>!  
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
                <li class="breadcrumb-item active">Giỏ hàng</li>
            </ol>
        </nav>
    </div>

    <!-- GIỎ HÀNG -->
    <div class="container mb-5">
        <h2 class="mb-4">
            <i class="bi bi-cart3"></i> Giỏ hàng của bạn
        </h2>

        <c:choose>
            <c:when test="${cart == null || cart.size() == 0}">
                <!-- GIỎ HÀNG TRỐNG -->
                <div class="text-center py-5">
                    <i class="bi bi-cart-x display-1 text-muted"></i>
                    <h4 class="mt-3">Giỏ hàng trống!</h4>
                    <p class="text-muted">Bạn chưa có sản phẩm nào trong giỏ hàng.</p>
                    <a href="/" class="btn btn-primary mt-3">
                        <i class="bi bi-shop"></i> Tiếp tục mua sắm
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <!-- CÓ SẢN PHẨM -->
                <div class="row">
                    <!-- CỘT TRÁI:  DANH SÁCH SẢN PHẨM -->
                    <div class="col-md-8">
                        <div class="card">
                            <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
                                <span><i class="bi bi-list-ul"></i> Danh sách sản phẩm</span>
                                <a href="/cart/clear" class="btn btn-sm btn-danger" 
                                   onclick="return confirm('Bạn có chắc muốn xóa toàn bộ giỏ hàng?')">
                                    <i class="bi bi-trash"></i> Xóa tất cả
                                </a>
                            </div>
                            <div class="card-body p-0">
                                <div class="table-responsive">
                                    <table class="table table-hover mb-0">
                                        <thead class="table-light">
                                            <tr>
                                                <th>Sản phẩm</th>
                                                <th class="text-center">Đơn giá</th>
                                                <th class="text-center">Số lượng</th>
                                                <th class="text-center">Thành tiền</th>
                                                <th class="text-center">Thao tác</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="item" items="${cart}">
                                                <tr>
                                                    <!-- SẢN PHẨM -->
                                                    <td>
                                                        <div class="d-flex align-items-center">
                                                            <img src="/images/${item.hinhAnh}" 
                                                                 class="cart-img me-3" 
                                                                 alt="${item.tenSanPham}"
                                                                 onerror="this.src='https://via.placeholder.com/80x80?text=No+Image'">
                                                            <div>
                                                                <a href="/san-pham/${item.maSanPham}" class="text-decoration-none">
                                                                    <strong>${item.tenSanPham}</strong>
                                                                </a>
                                                            </div>
                                                        </div>
                                                    </td>
                                                    
                                                    <!-- ĐƠN GIÁ -->
                                                    <td class="text-center align-middle">
                                                        <fmt:formatNumber value="${item.donGia}" type="number" groupingUsed="true"/> ₫
                                                    </td>
                                                    
                                                    <!-- SỐ LƯỢNG -->
                                                    <td class="text-center align-middle">
                                                        <form action="/cart/update" method="post" class="d-inline">
                                                            <input type="hidden" name="maSanPham" value="${item.maSanPham}">
                                                            <div class="input-group input-group-sm quantity-input mx-auto">
                                                                <button class="btn btn-outline-secondary" type="button"
                                                                        onclick="this.parentElement.querySelector('input').stepDown(); this.parentElement.parentElement.submit();">
                                                                    <i class="bi bi-dash"></i>
                                                                </button>
                                                                <input type="number" name="soLuong" class="form-control text-center" 
                                                                       value="${item.soLuong}" min="1" max="100"
                                                                       onchange="this.form.submit()">
                                                                <button class="btn btn-outline-secondary" type="button"
                                                                        onclick="this.parentElement.querySelector('input').stepUp(); this.parentElement.parentElement. submit();">
                                                                    <i class="bi bi-plus"></i>
                                                                </button>
                                                            </div>
                                                        </form>
                                                    </td>
                                                    
                                                    <!-- THÀNH TIỀN -->
                                                    <td class="text-center align-middle">
                                                        <strong class="text-danger">
                                                            <fmt:formatNumber value="${item.thanhTien}" type="number" groupingUsed="true"/> ₫
                                                        </strong>
                                                    </td>
                                                    
                                                    <!-- XÓA -->
                                                    <td class="text-center align-middle">
                                                        <a href="/cart/remove?id=${item.maSanPham}" 
                                                           class="btn btn-sm btn-outline-danger"
                                                           onclick="return confirm('Bạn có chắc muốn xóa sản phẩm này? ')">
                                                            <i class="bi bi-trash"></i>
                                                        </a>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                        
                        <!-- NÚT TIẾP TỤC MUA -->
                        <div class="mt-3">
                            <a href="/" class="btn btn-outline-primary">
                                <i class="bi bi-arrow-left"></i> Tiếp tục mua sắm
                            </a>
                        </div>
                    </div>

                    <!-- CỘT PHẢI: TỔNG TIỀN -->
                    <div class="col-md-4">
                        <div class="card">
                            <div class="card-header bg-success text-white">
                                <h5 class="mb-0"><i class="bi bi-calculator"></i> Tổng giỏ hàng</h5>
                            </div>
                            <div class="card-body">
                                <div class="d-flex justify-content-between mb-2">
                                    <span>Tổng sản phẩm:</span>
                                    <strong>${cart.size()}</strong>
                                </div>
                                <div class="d-flex justify-content-between mb-2">
                                    <span>Tổng số lượng:</span>
                                    <strong>${soLuongSanPham}</strong>
                                </div>
                                <hr>
                                <div class="d-flex justify-content-between mb-3">
                                    <span>Tạm tính:</span>
                                    <strong>
                                        <fmt:formatNumber value="${tongTien}" type="number" groupingUsed="true"/> ₫
                                    </strong>
                                </div>
                                <div class="d-flex justify-content-between mb-3">
                                    <span>Phí vận chuyển:</span>
                                    <span class="text-success">Miễn phí</span>
                                </div>
                                <hr>
                                <div class="d-flex justify-content-between mb-4">
                                    <h5>Tổng cộng:</h5>
                                    <h5 class="text-danger">
                                        <fmt:formatNumber value="${tongTien}" type="number" groupingUsed="true"/> ₫
                                    </h5>
                                </div>
                                
                                <div class="d-grid">
                                    <a href="/checkout" class="btn btn-success btn-lg">
                                        <i class="bi bi-credit-card"></i> Thanh toán
                                    </a>
                                </div>
                                
                                <div class="alert alert-info mt-3 mb-0">
                                    <small>
                                        <i class="bi bi-info-circle"></i>
                                        Miễn phí vận chuyển cho đơn từ 500. 000₫
                                    </small>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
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

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min. js"></script>
</body>
</html>