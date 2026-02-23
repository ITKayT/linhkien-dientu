<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Đặt hàng thành công - Linh Kiện Store</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        . success-icon {
            font-size: 5rem;
            color: #28a745;
            animation: bounce 1s ease;
        }
        @keyframes bounce {
            0%, 20%, 50%, 80%, 100% { transform: translateY(0); }
            40% { transform: translateY(-20px); }
            60% { transform: translateY(-10px); }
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
                </ul>
                
                <div class="d-flex align-items-center">
                    <c:if test="${nguoiDung != null}">
                        <span class="text-white me-3">
                            <i class="bi bi-person-circle"></i> 
                            Xin chào, <strong>${nguoiDung. tenNguoiDung}</strong>! 
                        </span>
                        <a href="/auth/logout" class="btn btn-sm btn-outline-light">
                            <i class="bi bi-box-arrow-right"></i> Đăng xuất
                        </a>
                    </c:if>
                </div>
            </div>
        </div>
    </nav>

    <!-- SUCCESS MESSAGE -->
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card shadow-lg">
                    <div class="card-body text-center py-5">
                        
                        <!-- ICON SUCCESS -->
                        <i class="bi bi-check-circle-fill success-icon"></i>
                        
                        <h2 class="mt-4 mb-3">Đặt hàng thành công!</h2>
                        <p class="text-muted mb-4">
                            Cảm ơn bạn đã mua hàng tại Linh Kiện Store. 
                            Chúng tôi sẽ liên hệ với bạn sớm nhất để xác nhận đơn hàng.
                        </p>

                        <!-- THÔNG TIN ĐƠN HÀNG -->
                        <div class="alert alert-success">
                            <h5><i class="bi bi-receipt"></i> Mã đơn hàng: <strong>#${order.maDonHang}</strong></h5>
                            <p class="mb-0">
                                Ngày đặt: <strong>${ngayDatFormatted}</strong>
                            </p>
                        </div>

                        <!-- CHI TIẾT -->
                        <div class="row text-start mt-4">
                            <div class="col-md-6">
                                <h6><i class="bi bi-truck"></i> Thông tin giao hàng: </h6>
                                <p class="mb-1"><strong>Người nhận: </strong> ${order.nguoiDung. tenNguoiDung}</p>
                                <p class="mb-1"><strong>SĐT:</strong> ${order.soDienThoai}</p>
                                <p class="mb-1"><strong>Địa chỉ:</strong> ${order.diaChiGiaoHang}</p>
                                <c:if test="${order.ghiChu != null && !order.ghiChu. isEmpty()}">
                                    <p class="mb-1"><strong>Ghi chú:</strong> ${order.ghiChu}</p>
                                </c:if>
                            </div>
                            <div class="col-md-6">
                                <h6><i class="bi bi-info-circle"></i> Thông tin đơn hàng:</h6>
                                <p class="mb-1"><strong>Trạng thái:</strong> 
                                    <span class="badge bg-warning">${order.trangThai}</span>
                                </p>
                                <p class="mb-1"><strong>Tổng tiền:</strong> 
                                    <span class="text-danger fs-5">
                                        <fmt:formatNumber value="${order.tongTien}" type="number" groupingUsed="true"/> ₫
                                    </span>
                                </p>
                                <p class="mb-1"><strong>Thanh toán: </strong> Khi nhận hàng (COD)</p>
                            </div>
                        </div>

                        <hr class="my-4">

                        <!-- BUTTONS -->
                        <div class="d-grid gap-2 d-md-flex justify-content-md-center">
                            <a href="/" class="btn btn-primary btn-lg">
                                <i class="bi bi-house"></i> Về trang chủ
                            </a>
                            <a href="/orders" class="btn btn-outline-secondary btn-lg">
                                <i class="bi bi-list-ul"></i> Xem đơn hàng của tôi
                            </a>
                        </div>

                        <!-- THÔNG BÁO -->
                        <div class="alert alert-info mt-4 mb-0">
                            <i class="bi bi-bell"></i>
                            Chúng tôi đã gửi email xác nhận đến <strong>${order.nguoiDung. email}</strong>
                        </div>

                    </div>
                </div>
            </div>
        </div>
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