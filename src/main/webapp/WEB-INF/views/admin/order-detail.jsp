<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi tiết đơn hàng #${order.maDonHang} - Admin</title>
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
        .info-label {
            font-weight: 600;
            color: #6c757d;
            margin-bottom: 0.5rem;
        }
        .info-value {
            font-size: 1.1rem;
            margin-bottom:  1.5rem;
        }
        .product-img {
            width: 60px;
            height: 60px;
            object-fit: cover;
            border-radius: 5px;
        }
        .status-badge {
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-weight: 500;
            font-size: 1rem;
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
            background: #28a745;
            color: #fff;
        }
        .status-huy {
            background: #dc3545;
            color:  #fff;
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
                    <i class="bi bi-receipt"></i> Chi tiết đơn hàng #${order. maDonHang}
                </h2>
                <a href="/admin/orders" class="btn btn-secondary">
                    <i class="bi bi-arrow-left"></i> Quay lại
                </a>
            </div>

            <!-- SUCCESS/ERROR -->
            <c:if test="${success == 'status_updated'}">
                <div class="alert alert-success alert-dismissible fade show">
                    <i class="bi bi-check-circle"></i> Cập nhật trạng thái thành công!
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <c:if test="${success == 'payment_confirmed'}">
                <div class="alert alert-success alert-dismissible fade show">
                    <i class="bi bi-check-circle"></i> Đã xác nhận thanh toán thành công!
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <c:if test="${param.success == 'updated'}">
                <div class="alert alert-success alert-dismissible fade show">
                    <i class="bi bi-check-circle"></i> Cập nhật thành công!
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <c:if test="${error != null}">
                <div class="alert alert-danger alert-dismissible fade show">
                    <i class="bi bi-exclamation-triangle"></i> ${error}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <div class="row">
                
                <!-- THÔNG TIN ĐƠN HÀNG -->
                <div class="col-md-4 mb-4">
                    <div class="card">
                        <div class="card-header bg-primary text-white">
                            <h5 class="mb-0"><i class="bi bi-info-circle"></i> Thông tin đơn hàng</h5>
                        </div>
                        <div class="card-body">
                            <div class="info-label">Mã đơn hàng:</div>
                            <div class="info-value"><strong>#${order.maDonHang}</strong></div>

                            <div class="info-label">Ngày đặt:</div>
                            <div class="info-value">
                                <i class="bi bi-calendar"></i>
                                ${order.formattedNgayDat}
                            </div>

                            <div class="info-label">Trạng thái đơn hàng:</div>
                            <div class="info-value">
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
                                        <span class="status-badge status-hoan-thanh">✔️ ${order.trangThai}</span>
                                    </c:when>
                                    <c:when test="${order.trangThai == 'Đã hủy'}">
                                        <span class="status-badge status-huy">❌ ${order.trangThai}</span>
                                    </c:when>
                                </c:choose>
                            </div>

                            <div class="info-label">Tổng tiền:</div>
                            <div class="info-value">
                                <h4 class="text-danger mb-0">
                                    <fmt:formatNumber value="${order.tongTien}" pattern="#,###"/> đ
                                </h4>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- THÔNG TIN KHÁCH HÀNG -->
                <div class="col-md-4 mb-4">
                    <div class="card">
                        <div class="card-header bg-info text-white">
                            <h5 class="mb-0"><i class="bi bi-person"></i> Thông tin khách hàng</h5>
                        </div>
                        <div class="card-body">
                            <div class="info-label">Họ tên:</div>
                            <div class="info-value">
                                <i class="bi bi-person-circle"></i>
                                ${order.nguoiDung.tenNguoiDung}
                            </div>

                            <div class="info-label">Email:</div>
                            <div class="info-value">
                                <i class="bi bi-envelope"></i>
                                ${order.nguoiDung.email}
                            </div>

                            <div class="info-label">Số điện thoại:</div>
                            <div class="info-value">
                                <i class="bi bi-telephone"></i>
                                ${order.soDienThoai}
                            </div>

                            <div class="info-label">Địa chỉ giao hàng:</div>
                            <div class="info-value">
                                <i class="bi bi-geo-alt"></i>
                                ${order. diaChiGiaoHang}
                            </div>

                            <c:if test="${order.ghiChu != null && ! order.ghiChu.isEmpty()}">
                                <div class="info-label">Ghi chú:</div>
                                <div class="info-value">
                                    <i class="bi bi-chat-left-text"></i>
                                    ${order.ghiChu}
                                </div>
                            </c:if>
                        </div>
                    </div>
                </div>

                <!-- THANH TOÁN & CẬP NHẬT -->
                <div class="col-md-4 mb-4">
                    
                    <!-- THANH TOÁN -->
                    <div class="card mb-3">
                        <div class="card-header bg-success text-white">
                            <h5 class="mb-0"><i class="bi bi-credit-card"></i> Thanh toán</h5>
                        </div>
                        <div class="card-body">
                            
                            <!-- Phương thức -->
                            <div class="info-label">Phương thức: </div>
                            <div class="info-value">
                                <c:choose>
                                    <c:when test="${order.phuongThucThanhToan == 'COD'}">
                                        <span class="badge bg-success">
                                            <i class="bi bi-cash-coin"></i> COD
                                        </span>
                                    </c:when>
                                    <c:when test="${order.phuongThucThanhToan == 'QRCODE'}">
                                        <span class="badge bg-primary">
                                            <i class="bi bi-qr-code"></i> QR Code
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-secondary">${order.phuongThucThanhToan}</span>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <!-- Trạng thái thanh toán -->
                            <div class="info-label">Trạng thái thanh toán:</div>
                            <div class="info-value">
                                <c:choose>
                                    <c:when test="${order.trangThaiThanhToan == 'Đã thanh toán'}">
                                        <span class="badge bg-success" style="font-size: 1rem;">
                                            <i class="bi bi-check-circle"></i> Đã thanh toán
                                        </span>
                                    </c:when>
                                    <c:when test="${order.trangThaiThanhToan == 'Chờ xác nhận thanh toán'}">
                                        <span class="badge bg-warning text-dark" style="font-size: 1rem;">
                                            <i class="bi bi-clock"></i> Chờ xác nhận
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-secondary" style="font-size: 1rem;">
                                            ${order.trangThaiThanhToan}
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <!-- Nút xác nhận thanh toán -->
                            <c:if test="${order.trangThaiThanhToan == 'Chờ xác nhận thanh toán'}">
                                <div class="alert alert-warning mb-3">
                                    <small>
                                        <i class="bi bi-exclamation-triangle"></i> 
                                        <strong>Chú ý: </strong> Kiểm tra sao kê ngân hàng! <br>
                                        <strong>Nội dung CK:</strong> <code>DH${String.format("%03d", order.maDonHang)}</code>
                                    </small>
                                </div>
                                
                                <form action="/admin/orders/${order.maDonHang}/confirm-payment" method="post">
                                    <button type="submit" class="btn btn-success w-100" 
                                            onclick="return confirm('⚠️ Đã kiểm tra sao kê ngân hàng?\n\nXác nhận đã nhận được tiền? ')">
                                        <i class="bi bi-check-circle"></i> Xác nhận đã thanh toán
                                    </button>
                                </form>
                            </c:if>

                            <c:if test="${order.trangThaiThanhToan == 'Đã thanh toán'}">
                                <div class="alert alert-success mb-0">
                                    <small>
                                        <i class="bi bi-check-circle-fill"></i> 
                                        Đơn hàng đã được thanh toán!
                                    </small>
                                </div>
                            </c:if>

                        </div>
                    </div>

                    <!-- CẬP NHẬT TRẠNG THÁI -->
                    <div class="card">
                        <div class="card-header bg-warning">
                            <h5 class="mb-0"><i class="bi bi-pencil"></i> Cập nhật trạng thái</h5>
                        </div>
                        <div class="card-body">
                            <form action="/admin/orders/${order. maDonHang}/update-status" method="post">
                                
                                <div class="mb-3">
                                    <label class="form-label fw-bold">Chọn trạng thái mới:</label>
                                    <select name="trangThai" class="form-select form-select-lg" required>
                                        <option value="Chờ xác nhận" ${order.trangThai == 'Chờ xác nhận' ? 'selected' : ''}>
                                            🕒 Chờ xác nhận
                                        </option>
                                        <option value="Đã xác nhận" ${order.trangThai == 'Đã xác nhận' ? 'selected' : ''}>
                                            ✅ Đã xác nhận
                                        </option>
                                        <option value="Đang giao" ${order.trangThai == 'Đang giao' ? 'selected' : ''}>
                                            🚚 Đang giao
                                        </option>
                                        <option value="Hoàn thành" ${order.trangThai == 'Hoàn thành' ? 'selected' : ''}>
                                            ✔️ Hoàn thành
                                        </option>
                                        <option value="Đã hủy" ${order.trangThai == 'Đã hủy' ? 'selected' :  ''}>
                                            ❌ Đã hủy
                                        </option>
                                    </select>
                                </div>

                                <div class="alert alert-info mb-3">
                                    <small>
                                        <i class="bi bi-info-circle"></i>
                                        <strong>Lưu ý:</strong><br>
                                        - Chuyển sang <strong>"Hoàn thành"</strong> → Tự động <strong>"Đã thanh toán"</strong><br>
                                        - COD: Chỉ hoàn thành khi đã thu tiền! 
                                    </small>
                                </div>

                                <button type="submit" class="btn btn-warning w-100" 
                                        onclick="return confirm('Xác nhận cập nhật trạng thái?')">
                                    <i class="bi bi-check-circle"></i> Cập nhật trạng thái
                                </button>
                            </form>

                            <hr>

                            <div class="mt-3">
                                <h6 class="fw-bold">Quy trình: </h6>
                                <ol class="small ps-3 mb-0">
                                    <li class="${order.trangThai == 'Chờ xác nhận' ? 'fw-bold text-primary' : 'text-muted'}">Chờ xác nhận</li>
                                    <li class="${order.trangThai == 'Đã xác nhận' ? 'fw-bold text-primary' : 'text-muted'}">Đã xác nhận</li>
                                    <li class="${order.trangThai == 'Đang giao' ? 'fw-bold text-primary' : 'text-muted'}">Đang giao</li>
                                    <li class="${order. trangThai == 'Hoàn thành' ? 'fw-bold text-success' : 'text-muted'}">Hoàn thành</li>
                                </ol>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- CHI TIẾT SẢN PHẨM -->
            <div class="card">
                <div class="card-header bg-success text-white">
                    <h5 class="mb-0"><i class="bi bi-cart"></i> Chi tiết sản phẩm</h5>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead class="table-light">
                                <tr>
                                    <th>Hình ảnh</th>
                                    <th>Sản phẩm</th>
                                    <th>Đơn giá</th>
                                    <th>Số lượng</th>
                                    <th>Thành tiền</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="detail" items="${order.orderDetails}">
                                    <tr>
                                        <td>
                                            <img src="/api/images/${detail.sanPham.hinhAnh}" 
                                                 class="product-img" 
                                                 alt="${detail.sanPham.tenSanPham}"
                                                 onerror="this.src='https://via.placeholder.com/60x60?text=No+Image'">
                                        </td>
                                        <td>
                                            <strong>${detail.sanPham.tenSanPham}</strong>
                                            <br>
                                            <small class="text-muted">
                                                ${detail.sanPham.loaiSanPham.tenLoaiSanPham} - 
                                                ${detail. sanPham.nhaSanXuat.tenNSX}
                                            </small>
                                        </td>
                                        <td>
                                            <fmt:formatNumber value="${detail.donGia}" pattern="#,###"/> đ
                                        </td>
                                        <td>
                                            <span class="badge bg-secondary">${detail. soLuong}</span>
                                        </td>
                                        <td>
                                            <strong class="text-danger">
                                                <fmt:formatNumber value="${detail.thanhTien}" pattern="#,###"/> đ
                                            </strong>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                            <tfoot class="table-light">
                                <tr>
                                    <td colspan="4" class="text-end">
                                        <h5 class="mb-0">Tổng cộng:</h5>
                                    </td>
                                    <td>
                                        <h4 class="text-danger mb-0">
                                            <fmt:formatNumber value="${order.tongTien}" pattern="#,###"/> đ
                                        </h4>
                                    </td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>