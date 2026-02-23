<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi tiết người dùng #${user.maNguoiDung} - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        body {
            margin:  0;
            padding:  0;
        }
        .sidebar {
            min-height: 100vh;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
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
            color: white !important;
            margin-right: 10px;
        }
        .info-label {
            font-weight: 600;
            color: #6c757d;
            margin-bottom: 0.5rem;
        }
        .info-value {
            font-size: 1.1rem;
            margin-bottom: 1.5rem;
        }
        .status-badge {
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-weight:  500;
            font-size: 1rem;
        }
        .status-active {
            background: #28a745;
            color:  #fff;
        }
        .status-locked {
            background: #dc3545;
            color: #fff;
        }
        .stat-box {
            text-align: center;
            padding: 1. 5rem;
            border-radius: 10px;
            background: #f8f9fa;
        }
        .stat-box h3 {
            margin:  0;
            color: #007bff;
        }
        .stat-box p {
            margin: 0.5rem 0 0 0;
            color: #6c757d;
        }
        .order-status {
            padding: 0.25rem 0.75rem;
            border-radius:  15px;
            font-size:  0.85rem;
            font-weight: 500;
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
                <a class="nav-link" href="/admin/products">
                    <i class="bi bi-box-seam"></i> Quản lý sản phẩm
                </a>
                <a class="nav-link" href="/admin/orders">
                    <i class="bi bi-receipt"></i> Quản lý đơn hàng
                </a>
                <a class="nav-link active" href="/admin/users">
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
                    <i class="bi bi-person-circle"></i> Chi tiết người dùng #${user.maNguoiDung}
                </h2>
                <a href="/admin/users" class="btn btn-secondary">
                    <i class="bi bi-arrow-left"></i> Quay lại
                </a>
            </div>

            <!-- SUCCESS/ERROR -->
            <c:if test="${param.success == 'status_updated'}">
                <div class="alert alert-success alert-dismissible fade show">
                    <i class="bi bi-check-circle"></i> Cập nhật trạng thái thành công!
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <div class="row">
                
                <!-- THÔNG TIN CƠ BẢN -->
                <div class="col-md-4 mb-4">
                    <div class="card">
                        <div class="card-header bg-primary text-white">
                            <h5 class="mb-0"><i class="bi bi-person"></i> Thông tin cơ bản</h5>
                        </div>
                        <div class="card-body">
                            <div class="text-center mb-4">
                                <i class="bi bi-person-circle" style="font-size: 100px; color: #007bff;"></i>
                            </div>

                            <div class="info-label">Họ tên:</div>
                            <div class="info-value">
                                <strong>${user.tenNguoiDung}</strong>
                            </div>

                            <div class="info-label">Email:</div>
                            <div class="info-value">
                                <i class="bi bi-envelope"></i>
                                ${user.email}
                            </div>

                            <div class="info-label">Tên tài khoản:</div>
                            <div class="info-value">
                                <code>${user.tenTaiKhoan}</code>
                            </div>

                            <div class="info-label">Số điện thoại:</div>
                            <div class="info-value">
                                <i class="bi bi-telephone"></i>
                                ${user.soDienThoai}
                            </div>

                            <div class="info-label">Địa chỉ:</div>
                            <div class="info-value">
                                <i class="bi bi-geo-alt"></i>
                                ${user.diaChi}
                            </div>

                            <div class="info-label">Trạng thái:</div>
                            <div class="info-value">
                                <c:choose>
                                    <c:when test="${user.quyen}">
                                        <span class="status-badge status-active">
                                            <i class="bi bi-check-circle"></i> Hoạt động
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="status-badge status-locked">
                                            <i class="bi bi-x-circle"></i> Bị khóa
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- THỐNG KÊ & QUẢN LÝ -->
                <div class="col-md-8 mb-4">
                    
                    <!-- THỐNG KÊ -->
                    <div class="card mb-4">
                        <div class="card-header bg-info text-white">
                            <h5 class="mb-0"><i class="bi bi-bar-chart"></i> Thống kê</h5>
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <div class="stat-box">
                                        <h3>${totalOrders}</h3>
                                        <p><i class="bi bi-receipt"></i> Tổng đơn hàng</p>
                                    </div>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <div class="stat-box">
                                        <h3 class="text-success">
                                            <fmt:formatNumber value="${totalSpent}" pattern="#,###"/> đ
                                        </h3>
                                        <p><i class="bi bi-currency-dollar"></i> Tổng chi tiêu</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- QUẢN LÝ TÀI KHOẢN -->
                    <div class="card">
                        <div class="card-header bg-warning">
                            <h5 class="mb-0"><i class="bi bi-gear"></i> Quản lý tài khoản</h5>
                        </div>
                        <div class="card-body">
                            <form action="/admin/users/${user.maNguoiDung}/toggle-status" method="post">
                                <div class="alert alert-info">
                                    <i class="bi bi-info-circle"></i>
                                    <strong>Lưu ý:</strong>
                                    <c:choose>
                                        <c:when test="${user.quyen}">
                                            Tài khoản đang <strong>HOẠT ĐỘNG</strong>.  
                                            Click nút bên dưới để <strong>KHÓA</strong> tài khoản này.
                                        </c:when>
                                        <c:otherwise>
                                            Tài khoản đang bị <strong>KHÓA</strong>. 
                                            Click nút bên dưới để <strong>MỞ KHÓA</strong> tài khoản này.
                                        </c:otherwise>
                                    </c:choose>
                                </div>

                                <c:choose>
                                    <c:when test="${user.quyen}">
                                        <button type="submit" 
                                                class="btn btn-danger w-100" 
                                                onclick="return confirm('Bạn có chắc muốn KHÓA tài khoản này?')">
                                            <i class="bi bi-lock"></i> Khóa tài khoản
                                        </button>
                                    </c:when>
                                    <c:otherwise>
                                        <button type="submit" 
                                                class="btn btn-success w-100" 
                                                onclick="return confirm('Bạn có chắc muốn MỞ KHÓA tài khoản này?')">
                                            <i class="bi bi-unlock"></i> Mở khóa tài khoản
                                        </button>
                                    </c:otherwise>
                                </c:choose>
                            </form>
                        </div>
                    </div>

                </div>

            </div>

            <!-- LỊCH SỬ ĐƠN HÀNG -->
            <div class="card">
                <div class="card-header bg-success text-white">
                    <h5 class="mb-0"><i class="bi bi-clock-history"></i> Lịch sử đơn hàng (${totalOrders} đơn)</h5>
                </div>
                <div class="card-body">
                    <c:choose>
                        <c:when test="${totalOrders > 0}">
                            <div class="table-responsive">
                                <table class="table table-hover align-middle">
                                    <thead class="table-light">
                                        <tr>
                                            <th>Mã ĐH</th>
                                            <th>Ngày đặt</th>
                                            <th>Tổng tiền</th>
                                            <th>Trạng thái</th>
                                            <th>Thao tác</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="order" items="${orders}">
                                            <tr>
                                                <td><strong>#${order.maDonHang}</strong></td>
                                                <td>
                                                    <i class="bi bi-calendar"></i>
                                                    ${order.formattedNgayDat}
                                                </td>
                                                <td>
                                                    <strong class="text-danger">
                                                        <fmt:formatNumber value="${order.tongTien}" pattern="#,###"/> đ
                                                    </strong>
                                                </td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${order.trangThai == 'Chờ xác nhận'}">
                                                            <span class="order-status" style="background: #ffc107; color: #000;">
                                                                🕒 ${order.trangThai}
                                                            </span>
                                                        </c:when>
                                                        <c:when test="${order.trangThai == 'Đã xác nhận'}">
                                                            <span class="order-status" style="background: #17a2b8; color: #fff;">
                                                                ✅ ${order.trangThai}
                                                            </span>
                                                        </c:when>
                                                        <c:when test="${order.trangThai == 'Đang giao'}">
                                                            <span class="order-status" style="background: #007bff; color: #fff;">
                                                                🚚 ${order.trangThai}
                                                            </span>
                                                        </c:when>
                                                        <c:when test="${order.trangThai == 'Hoàn thành'}">
                                                            <span class="order-status" style="background: #28a745; color: #fff;">
                                                                ✔️ ${order.trangThai}
                                                            </span>
                                                        </c:when>
                                                        <c:when test="${order.trangThai == 'Đã hủy'}">
                                                            <span class="order-status" style="background: #dc3545; color: #fff;">
                                                                ❌ ${order.trangThai}
                                                            </span>
                                                        </c:when>
                                                    </c:choose>
                                                </td>
                                                <td>
                                                    <a href="/admin/orders/${order.maDonHang}" 
                                                       class="btn btn-sm btn-primary">
                                                        <i class="bi bi-eye"></i> Xem
                                                    </a>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="text-center py-5">
                                <i class="bi bi-inbox fs-1 text-muted"></i>
                                <p class="text-muted mt-2">Người dùng chưa có đơn hàng nào</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>