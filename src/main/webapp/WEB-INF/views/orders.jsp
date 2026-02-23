<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Đơn hàng của tôi - Linh Kiện Store</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        .order-card {
            transition: transform 0.2s;
        }
        .order-card:hover {
            transform:  translateY(-5px);
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        .status-badge {
            font-size: 0.9rem;
            padding: 0.4rem 0.8rem;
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
                        <a class="nav-link active" href="/orders">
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
	            <li class="breadcrumb-item active">Đơn hàng của tôi</li>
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

    <!-- DANH SÁCH ĐƠN HÀNG -->
    <div class="container mb-5">
        <h2 class="mb-4">
            <i class="bi bi-list-ul"></i> Đơn hàng của tôi
        </h2>

        <c:choose>
            <c:when test="${orders == null || orders.size() == 0}">
                <!-- CHƯA CÓ ĐƠN HÀNG -->
                <div class="text-center py-5">
                    <i class="bi bi-inbox display-1 text-muted"></i>
                    <h4 class="mt-3">Bạn chưa có đơn hàng nào!</h4>
                    <p class="text-muted">Hãy mua sắm ngay để trải nghiệm dịch vụ của chúng tôi. </p>
                    <a href="/" class="btn btn-primary mt-3">
                        <i class="bi bi-shop"></i> Mua sắm ngay
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <!-- CÓ ĐƠN HÀNG -->
                <c:forEach var="orderData" items="${ordersData}">
					    <c:set var="order" value="${orderData. order}"/>
					    <c:set var="ngayDatFormatted" value="${orderData. ngayDatFormatted}"/>
					    
					    <div class="col-md-12 mb-3">
					        <div class="card order-card">
					            <div class="card-body">
					                <div class="row align-items-center">
					                    
					                    <!-- CỘT 1: MÃ ĐƠN & NGÀY -->
					                    <div class="col-md-3">
					                        <h5 class="mb-1">
					                            <i class="bi bi-receipt"></i> 
					                            Đơn hàng #${order.maDonHang}
					                        </h5>
					                        <small class="text-muted">
					                            <i class="bi bi-calendar"></i> 
					                            ${ngayDatFormatted}
					                        </small>
					                    </div>

                                        <!-- CỘT 2: TRẠNG THÁI -->
                                        <div class="col-md-2 text-center">
                                            <c:choose>
                                                <c:when test="${order.trangThai == 'Chờ xác nhận'}">
                                                    <span class="badge bg-warning status-badge">
                                                        <i class="bi bi-clock"></i> ${order.trangThai}
                                                    </span>
                                                </c:when>
                                                <c:when test="${order.trangThai == 'Đã xác nhận'}">
                                                    <span class="badge bg-info status-badge">
                                                        <i class="bi bi-check-circle"></i> ${order.trangThai}
                                                    </span>
                                                </c:when>
                                                <c:when test="${order.trangThai == 'Đang giao'}">
                                                    <span class="badge bg-primary status-badge">
                                                        <i class="bi bi-truck"></i> ${order.trangThai}
                                                    </span>
                                                </c:when>
                                                <c:when test="${order.trangThai == 'Hoàn thành'}">
                                                    <span class="badge bg-success status-badge">
                                                        <i class="bi bi-check-all"></i> ${order.trangThai}
                                                    </span>
                                                </c:when>
                                                <c:when test="${order. trangThai == 'Đã hủy'}">
                                                    <span class="badge bg-danger status-badge">
                                                        <i class="bi bi-x-circle"></i> ${order.trangThai}
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge bg-secondary status-badge">
                                                        ${order.trangThai}
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>

                                        <!-- CỘT 3: ĐỊA CHỈ -->
                                        <div class="col-md-3">
                                            <small class="text-muted d-block">
                                                <i class="bi bi-geo-alt"></i> Địa chỉ giao hàng:
                                            </small>
                                            <span class="text-truncate d-block" style="max-width: 200px;" title="${order. diaChiGiaoHang}">
                                                ${order.diaChiGiaoHang}
                                            </span>
                                            <small class="text-muted">
                                                <i class="bi bi-telephone"></i> ${order.soDienThoai}
                                            </small>
                                        </div>

                                        <!-- CỘT 4: TỔNG TIỀN -->
                                        <div class="col-md-2 text-center">
                                            <small class="text-muted d-block">Tổng tiền:</small>
                                            <h5 class="text-danger mb-0">
                                                <fmt:formatNumber value="${order.tongTien}" type="number" groupingUsed="true"/> ₫
                                            </h5>
                                        </div>

                                        <!-- CỘT 5: ACTIONS -->
										<div class="col-md-2 text-end">
										    <a href="/orders/${order.maDonHang}" class="btn btn-primary btn-sm">
										        <i class="bi bi-eye"></i> Chi tiết
										    </a>
										    
										    <!-- ✅ NÚT HỦY -->
										    <c:if test="${order.trangThai == 'Chờ xác nhận'}">
										        <form action="/orders/${order.maDonHang}/cancel" method="post" class="d-inline mt-1">
										            <button type="submit" class="btn btn-outline-danger btn-sm" 
										                    onclick="return confirm('⚠️ Bạn có chắc muốn hủy đơn hàng #${order.maDonHang}?\n\nSau khi hủy sẽ không thể khôi phục!')">
										                <i class="bi bi-x-circle"></i> Hủy
										            </button>
										        </form>
										    </c:if>
										</div>

                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>

                <!-- THỐNG KÊ -->
                <div class="card mt-4 bg-light">
                    <div class="card-body">
                        <div class="row text-center">
                            <div class="col-md-4">
                                <h3 class="text-primary">${orders.size()}</h3>
                                <small class="text-muted">Tổng đơn hàng</small>
                            </div>
                            <div class="col-md-4">
                                <h3 class="text-warning">
                                    <c:set var="choXacNhan" value="0"/>
                                    <c:forEach var="order" items="${orders}">
                                        <c:if test="${order.trangThai == 'Chờ xác nhận'}">
                                            <c:set var="choXacNhan" value="${choXacNhan + 1}"/>
                                        </c:if>
                                    </c:forEach>
                                    ${choXacNhan}
                                </h3>
                                <small class="text-muted">Chờ xác nhận</small>
                            </div>
                            <div class="col-md-4">
                                <h3 class="text-success">
                                    <c:set var="hoanThanh" value="0"/>
                                    <c:forEach var="order" items="${orders}">
                                        <c:if test="${order.trangThai == 'Hoàn thành'}">
                                            <c:set var="hoanThanh" value="${hoanThanh + 1}"/>
                                        </c:if>
                                    </c:forEach>
                                    ${hoanThanh}
                                </h3>
                                <small class="text-muted">Hoàn thành</small>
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

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle. min.js"></script>
</body>
</html>