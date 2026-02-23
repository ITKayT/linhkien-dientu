<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Chi tiết đơn hàng #${order.maDonHang} - Linh Kiện Store</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons. css">
    <style>
        .timeline {
            position: relative;
            padding: 20px 0;
        }
        .timeline-item {
            padding-left: 40px;
            position: relative;
            padding-bottom: 20px;
        }
        .timeline-item::before {
            content: '';
            position: absolute;
            left: 8px;
            top: 0;
            bottom: -20px;
            width: 2px;
            background:  #dee2e6;
        }
        .timeline-item:last-child::before {
            display: none;
        }
        .timeline-icon {
            position: absolute;
            left: 0;
            top: 0;
            width: 20px;
            height: 20px;
            border-radius: 50%;
            background: #6c757d;
            border:  3px solid white;
        }
        .timeline-icon.active {
            background: #28a745;
        }
        .product-img {
            width: 80px;
            height: 80px;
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
                    <li class="nav-item">
                        <a class="nav-link" href="/orders">
                            <i class="bi bi-list-ul"></i> Đơn hàng của tôi
                        </a>
                    </li>
                </ul>
                
                <div class="d-flex align-items-center">
                    <span class="text-white me-3">
                        <i class="bi bi-person-circle"></i> 
                        Xin chào, <strong>${nguoiDung.tenNguoiDung}</strong>!  
                    </span>
                    <a href="/auth/logout" class="btn btn-sm btn-outline-light">
                        <i class="bi bi-box-arrow-right"></i> Đăng xuất
                    </a>
                </div>
            </div>
        </div>
    </nav>

    <!-- BREADCRUMB -->
	<div class="container">
	    <nav aria-label="breadcrumb">
	        <ol class="breadcrumb">
	            <li class="breadcrumb-item"><a href="/">Trang chủ</a></li>
	            <li class="breadcrumb-item"><a href="/orders">Đơn hàng của tôi</a></li>
	            <li class="breadcrumb-item active">Chi tiết đơn hàng #${order.maDonHang}</li>
	        </ol>
	    </nav>
	    
	    <!-- ✅ ALERTS -->
	    <c:if test="${success != null}">
	        <div class="alert alert-success alert-dismissible fade show">
	            <i class="bi bi-check-circle-fill"></i> ${success}
	            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
	        </div>
	    </c:if>
	    
	    <c:if test="${error != null}">
	        <div class="alert alert-danger alert-dismissible fade show">
	            <i class="bi bi-exclamation-triangle-fill"></i> ${error}
	            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
	        </div>
	    </c:if>
	</div>

    <!-- CHI TIẾT ĐƠN HÀNG -->
    <div class="container mb-5">
        
        <!-- HEADER -->
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2>
                <i class="bi bi-receipt"></i> Đơn hàng #${order.maDonHang}
            </h2>
            <c:choose>
                <c:when test="${order.trangThai == 'Chờ xác nhận'}">
                    <span class="badge bg-warning fs-5">
                        <i class="bi bi-clock"></i> ${order.trangThai}
                    </span>
                </c:when>
                <c:when test="${order.trangThai == 'Đã xác nhận'}">
                    <span class="badge bg-info fs-5">
                        <i class="bi bi-check-circle"></i> ${order. trangThai}
                    </span>
                </c:when>
                <c:when test="${order.trangThai == 'Đang giao'}">
                    <span class="badge bg-primary fs-5">
                        <i class="bi bi-truck"></i> ${order.trangThai}
                    </span>
                </c:when>
                <c:when test="${order.trangThai == 'Hoàn thành'}">
                    <span class="badge bg-success fs-5">
                        <i class="bi bi-check-all"></i> ${order.trangThai}
                    </span>
                </c:when>
                <c:when test="${order.trangThai == 'Đã hủy'}">
                    <span class="badge bg-danger fs-5">
                        <i class="bi bi-x-circle"></i> ${order.trangThai}
                    </span>
                </c:when>
                <c:otherwise>
                    <span class="badge bg-secondary fs-5">
                        ${order.trangThai}
                    </span>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="row">
            
            <!-- CỘT TRÁI -->
            <div class="col-md-8">
                
                <!-- TIMELINE TRẠNG THÁI -->
                <div class="card mb-4">
                    <div class="card-header bg-primary text-white">
                        <h5 class="mb-0"><i class="bi bi-clock-history"></i> Trạng thái đơn hàng</h5>
                    </div>
                    <div class="card-body">
                        <div class="timeline">
                            <div class="timeline-item">
							    <div class="timeline-icon active"></div>
							    <strong>Đơn hàng đã đặt</strong>
							    <p class="text-muted mb-0">
							        ${ngayDatFormatted1}
							    </p>
							</div>
                            <div class="timeline-item">
                                <div class="timeline-icon ${order.trangThai != 'Chờ xác nhận' && order.trangThai != 'Đã hủy' ? 'active' : ''}"></div>
                                <strong>Đã xác nhận</strong>
                                <p class="text-muted mb-0">Đơn hàng đã được xác nhận</p>
                            </div>
                            <div class="timeline-item">
                                <div class="timeline-icon ${order. trangThai == 'Đang giao' || order.trangThai == 'Hoàn thành' ? 'active' : ''}"></div>
                                <strong>Đang giao hàng</strong>
                                <p class="text-muted mb-0">Đơn hàng đang được vận chuyển</p>
                            </div>
                            <div class="timeline-item">
                                <div class="timeline-icon ${order.trangThai == 'Hoàn thành' ? 'active' :  ''}"></div>
                                <strong>Hoàn thành</strong>
                                <p class="text-muted mb-0">Đơn hàng đã được giao thành công</p>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- SẢN PHẨM -->
                <div class="card">
                    <div class="card-header bg-success text-white">
                        <h5 class="mb-0"><i class="bi bi-box-seam"></i> Sản phẩm</h5>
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
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="detail" items="${order.orderDetails}">
                                        <tr>
                                            <td>
                                                <div class="d-flex align-items-center">
                                                    <img src="/images/${detail.sanPham.hinhAnh}" 
                                                         class="product-img me-3" 
                                                         alt="${detail.sanPham.tenSanPham}"
                                                         onerror="this.src='https://via.placeholder.com/80x80? text=No+Image'">
                                                    <div>
                                                        <a href="/san-pham/${detail.sanPham.maSanPham}" class="text-decoration-none">
                                                            <strong>${detail.sanPham.tenSanPham}</strong>
                                                        </a>
                                                    </div>
                                                </div>
                                            </td>
                                            <td class="text-center align-middle">
                                                <fmt:formatNumber value="${detail. donGia}" type="number" groupingUsed="true"/> ₫
                                            </td>
                                            <td class="text-center align-middle">
                                                x${detail.soLuong}
                                            </td>
                                            <td class="text-center align-middle">
                                                <strong class="text-danger">
                                                    <fmt:formatNumber value="${detail.thanhTien}" type="number" groupingUsed="true"/> ₫
                                                </strong>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                                <tfoot class="table-light">
                                    <tr>
                                        <td colspan="3" class="text-end"><strong>Tổng cộng:</strong></td>
                                        <td class="text-center">
                                            <h5 class="text-danger mb-0">
                                                <fmt:formatNumber value="${order.tongTien}" type="number" groupingUsed="true"/> ₫
                                            </h5>
                                        </td>
                                    </tr>
                                </tfoot>
                            </table>
                        </div>
                    </div>
                </div>

            </div>

            <!-- CỘT PHẢI -->
            <div class="col-md-4">
                
                <!-- THÔNG TIN GIAO HÀNG -->
                <div class="card mb-4">
                    <div class="card-header bg-info text-white">
                        <h5 class="mb-0"><i class="bi bi-truck"></i> Thông tin giao hàng</h5>
                    </div>
                    <div class="card-body">
                        <p class="mb-2">
                            <i class="bi bi-person"></i> 
                            <strong>Người nhận:</strong><br>
                            ${order. nguoiDung.tenNguoiDung}
                        </p>
                        <p class="mb-2">
                            <i class="bi bi-telephone"></i> 
                            <strong>SĐT:</strong><br>
                            ${order.soDienThoai}
                        </p>
                        <p class="mb-2">
                            <i class="bi bi-geo-alt"></i> 
                            <strong>Địa chỉ:</strong><br>
                            ${order. diaChiGiaoHang}
                        </p>
                        <c:if test="${order.ghiChu != null && !order.ghiChu. isEmpty()}">
                            <p class="mb-0">
                                <i class="bi bi-chat-left-text"></i> 
                                <strong>Ghi chú: </strong><br>
                                ${order.ghiChu}
                            </p>
                        </c:if>
                    </div>
                </div>

                <!-- THÔNG TIN ĐƠN HÀNG -->
                <div class="card mb-4">
                    <div class="card-header bg-warning">
                        <h5 class="mb-0"><i class="bi bi-info-circle"></i> Thông tin đơn hàng</h5>
                    </div>
                    <div class="card-body">
                        <p class="mb-2">
                            <strong>Mã đơn hàng: </strong><br>
                            #${order.maDonHang}
                        </p>
                        <p class="mb-2">
						    <strong>Ngày đặt:</strong><br>
						    ${ngayDatFormatted2}
						</p>
                        <p class="mb-2">
                            <strong>Thanh toán:</strong><br>
                            Khi nhận hàng (COD)
                        </p>
                        <p class="mb-0">
                            <strong>Tổng tiền:</strong><br>
                            <span class="text-danger fs-5">
                                <fmt:formatNumber value="${order.tongTien}" type="number" groupingUsed="true"/> ₫
                            </span>
                        </p>
                    </div>
                </div>

                <!-- ACTIONS -->
				<div class="d-grid gap-2">
				    <a href="/orders" class="btn btn-outline-secondary">
				        <i class="bi bi-arrow-left"></i> Quay lại danh sách
				    </a>
				    
				    <!-- ✅ NÚT HỦY ĐƠN -->
				    <c:if test="${order.trangThai == 'Chờ xác nhận'}">
				        <form action="/orders/${order.maDonHang}/cancel" method="post">
				            <button type="submit" class="btn btn-danger w-100" 
				                    onclick="return confirm('⚠️ Bạn có chắc muốn hủy đơn hàng này?\n\n' +
				                                           'Mã đơn:  #${order.maDonHang}\n' +
				                                           'Tổng tiền: ${order. tongTien}₫\n\n' +
				                                           'Sau khi hủy sẽ không thể khôi phục!')">
				                <i class="bi bi-x-circle"></i> Hủy đơn hàng
				            </button>
				        </form>
				    </c:if>
				    
				    <!-- NÚT ĐÁNH GIÁ (Khi hoàn thành) -->
				    <c:if test="${order. trangThai == 'Hoàn thành'}">
				        <button class="btn btn-warning" onclick="alert('Tính năng đánh giá đang phát triển')">
				            <i class="bi bi-star"></i> Đánh giá sản phẩm
				        </button>
				    </c:if>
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

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>