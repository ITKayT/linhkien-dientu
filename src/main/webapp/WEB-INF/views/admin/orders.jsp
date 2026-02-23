<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý đơn hàng - Admin</title>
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
        .status-badge {
            padding: 0.5rem 1rem;
            border-radius:  20px;
            font-weight: 500;
        }
        .status-cho {
            background: #ffc107;
            color: #000;
        }
        .status-xac-nhan {
            background: #17a2b8;
            color: #fff;
        }
        .status-dang-giao {
            background: #007bff;
            color: #fff;
        }
        .status-hoan-thanh {
            background:  #28a745;
            color: #fff;
        }
        .status-huy {
            background: #dc3545;
            color: #fff;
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
                <a class="nav-link active" href="/admin/orders">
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
                    <i class="bi bi-receipt"></i> Quản lý đơn hàng
                </h2>
            </div>

            <!-- SUCCESS/ERROR -->
            <c:if test="${param.success == 'updated'}">
                <div class="alert alert-success alert-dismissible fade show">
                    <i class="bi bi-check-circle"></i> Cập nhật trạng thái thành công! 
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <!-- FILTER -->
            <div class="card mb-4">
                <div class="card-body">
                    <div class="row align-items-center">
                        <div class="col-md-8">
                            <div class="btn-group" role="group">
                                <a href="/admin/orders" class="btn ${currentStatus == null ? 'btn-primary' :  'btn-outline-primary'}">
                                    Tất cả
                                </a>
                                <a href="/admin/orders?status=Chờ xác nhận" 
                                   class="btn ${currentStatus == 'Chờ xác nhận' ? 'btn-warning' : 'btn-outline-warning'}">
                                    Chờ xác nhận
                                </a>
                                <a href="/admin/orders?status=Đã xác nhận" 
                                   class="btn ${currentStatus == 'Đã xác nhận' ? 'btn-info' : 'btn-outline-info'}">
                                    Đã xác nhận
                                </a>
                                <a href="/admin/orders?status=Đang giao" 
                                   class="btn ${currentStatus == 'Đang giao' ? 'btn-primary' : 'btn-outline-primary'}">
                                    Đang giao
                                </a>
                                <a href="/admin/orders?status=Hoàn thành" 
                                   class="btn ${currentStatus == 'Hoàn thành' ? 'btn-success' : 'btn-outline-success'}">
                                    Hoàn thành
                                </a>
                                <a href="/admin/orders?status=Đã hủy" 
                                   class="btn ${currentStatus == 'Đã hủy' ? 'btn-danger' : 'btn-outline-danger'}">
                                    Đã hủy
                                </a>
                            </div>
                        </div>
                        <div class="col-md-4 text-end">
                            <span class="badge bg-secondary fs-6">
                                Tổng:  ${orders.totalElements} đơn
                            </span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- TABLE -->
            <div class="card">
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead class="table-light">
                                <tr>
                                    <th>Mã ĐH</th>
                                    <th>Khách hàng</th>
                                    <th>Ngày đặt</th>
                                    <th>Tổng tiền</th>
                                    <th>Trạng thái</th>
                                    <th>Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="order" items="${orders.content}">
                                    <tr>
                                        <td><strong>#${order.maDonHang}</strong></td>
                                        <td>
                                            <i class="bi bi-person"></i>
                                            ${order.nguoiDung.tenNguoiDung}
                                            <br>
                                            <small class="text-muted">${order.soDienThoai}</small>
                                        </td>
                                        <td>
                                            ${order.formattedNgayDat}
                                        </td>
                                        <td>
                                            <strong class="text-danger">
                                                <fmt:formatNumber value="${order. tongTien}" pattern="#,###"/> đ
                                            </strong>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${order.trangThai == 'Chờ xác nhận'}">
                                                    <span class="status-badge status-cho">🕒 ${order.trangThai}</span>
                                                </c:when>
                                                <c:when test="${order.trangThai == 'Đã xác nhận'}">
                                                    <span class="status-badge status-xac-nhan">✅ ${order.trangThai}</span>
                                                </c:when>
                                                <c:when test="${order.trangThai == 'Đang giao'}">
                                                    <span class="status-badge status-dang-giao">🚚 ${order.trangThai}</span>
                                                </c:when>
                                                <c:when test="${order.trangThai == 'Hoàn thành'}">
                                                    <span class="status-badge status-hoan-thanh">✔️ ${order. trangThai}</span>
                                                </c:when>
                                                <c:when test="${order.trangThai == 'Đã hủy'}">
                                                    <span class="status-badge status-huy">❌ ${order.trangThai}</span>
                                                </c:when>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <a href="/admin/orders/${order.maDonHang}" 
                                               class="btn btn-sm btn-primary">
                                                <i class="bi bi-eye"></i> Chi tiết
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>
                                
                                <c:if test="${orders.totalElements == 0}">
                                    <tr>
                                        <td colspan="6" class="text-center py-4">
                                            <i class="bi bi-inbox fs-1 text-muted"></i>
                                            <p class="text-muted mt-2">Chưa có đơn hàng nào</p>
                                        </td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>

                    <!-- PAGINATION -->
                    <c:if test="${orders.totalPages > 1}">
                        <nav class="mt-4">
                            <ul class="pagination justify-content-center">
                                <c:forEach begin="0" end="${orders.totalPages - 1}" var="i">
                                    <li class="page-item ${i == currentPage ? 'active' : ''}">
                                        <a class="page-link" 
                                           href="/admin/orders?page=${i}${currentStatus != null ? '&status='.concat(currentStatus) : ''}">
                                            ${i + 1}
                                        </a>
                                    </li>
                                </c:forEach>
                            </ul>
                        </nav>
                    </c:if>

                </div>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>