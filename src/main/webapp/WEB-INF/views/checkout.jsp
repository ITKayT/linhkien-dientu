<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Thanh toán - Linh Kiện Store</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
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
                        Xin chào, <strong>${nguoiDung. tenNguoiDung}</strong>! 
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
                <li class="breadcrumb-item"><a href="/cart">Giỏ hàng</a></li>
                <li class="breadcrumb-item active">Thanh toán</li>
            </ol>
        </nav>
    </div>

    <!-- THANH TOÁN -->
    <div class="container mb-5">
        <h2 class="mb-4">
            <i class="bi bi-credit-card"></i> Thanh toán
        </h2>

        <c:if test="${error != null}">
            <div class="alert alert-danger alert-dismissible fade show">
                <i class="bi bi-exclamation-triangle-fill"></i> ${error}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <form action="/checkout" method="post" onsubmit="return validateForm()">
            <div class="row">
                
                <!-- CỘT TRÁI:  THÔNG TIN GIAO HÀNG -->
                <div class="col-md-7">
                    <div class="card mb-4">
                        <div class="card-header bg-primary text-white">
                            <h5 class="mb-0"><i class="bi bi-truck"></i> Thông tin giao hàng</h5>
                        </div>
                        <div class="card-body">
                            
                            <!-- HỌ TÊN (readonly) -->
                            <div class="mb-3">
                                <label class="form-label">
                                    <i class="bi bi-person"></i> Họ tên người nhận
                                </label>
                                <input type="text" class="form-control" 
                                       value="${nguoiDung.tenNguoiDung}" readonly>
                            </div>

                            <!-- SỐ ĐIỆN THOẠI -->
                            <div class="mb-3">
                                <label class="form-label">
                                    <i class="bi bi-telephone"></i> Số điện thoại 
                                    <span class="text-danger">*</span>
                                </label>
                                <input type="text" name="soDienThoai" class="form-control" 
                                       value="${nguoiDung.soDienThoai != null ? nguoiDung. soDienThoai : ''}"
                                       pattern="[0-9]{10,11}" 
                                       placeholder="0123456789" required>
                            </div>

                            <!-- ĐỊA CHỈ GIAO HÀNG -->
                            <div class="mb-3">
                                <label class="form-label">
                                    <i class="bi bi-geo-alt"></i> Địa chỉ giao hàng 
                                    <span class="text-danger">*</span>
                                </label>
                                <textarea name="diaChiGiaoHang" class="form-control" rows="3" 
                                          placeholder="Số nhà, đường, phường/xã, quận/huyện, tỉnh/thành phố" required>${nguoiDung.diaChi != null ? nguoiDung. diaChi : ''}</textarea>
                            </div>

                            <!-- GHI CHÚ -->
                            <div class="mb-3">
                                <label class="form-label">
                                    <i class="bi bi-chat-left-text"></i> Ghi chú (tùy chọn)
                                </label>
                                <textarea name="ghiChu" class="form-control" rows="2" 
                                          placeholder="Ghi chú thêm về đơn hàng (thời gian giao, yêu cầu đặc biệt...)"></textarea>
                            </div>

                        </div>
                    </div>

                    <!-- PHƯƠNG THỨC THANH TOÁN -->
                    <div class="card">
                        <div class="card-header bg-success text-white">
                            <h5 class="mb-0"><i class="bi bi-wallet2"></i> Phương thức thanh toán</h5>
                        </div>
                        <div class="card-body">
                            <!-- 1. COD -->
					        <div class="form-check mb-3 p-3 border rounded" style="cursor: pointer;">
					            <input class="form-check-input" type="radio" name="paymentMethod" 
					                   id="cod" value="COD" checked>
					            <label class="form-check-label w-100" for="cod" style="cursor: pointer;">
					                <div class="d-flex align-items-center">
					                    <i class="bi bi-cash-coin fs-2 text-success me-3"></i>
					                    <div>
					                        <strong class="d-block">Thanh toán khi nhận hàng (COD)</strong>
					                        <small class="text-muted">
					                            Thanh toán bằng tiền mặt khi shipper giao hàng
					                        </small>
					                    </div>
					                </div>
					            </label>
					        </div>
								
                            <!-- 2. QR CODE (MỚI) -->
					        <div class="form-check mb-3 p-3 border rounded" style="cursor: pointer;">
					            <input class="form-check-input" type="radio" name="paymentMethod" 
					                   id="qrcode" value="QRCODE">
					            <label class="form-check-label w-100" for="qrcode" style="cursor: pointer;">
					                <div class="d-flex align-items-center">
					                    <i class="bi bi-qr-code fs-2 text-primary me-3"></i>
					                    <div>
					                        <strong class="d-block">Quét mã QR ngân hàng</strong>
					                        <small class="text-muted">
					                            Quét QR bằng app ngân hàng để chuyển khoản nhanh chóng
					                        </small>
					                    </div>
					                </div>
					            </label>
					        </div>

                            <!-- ✅ 3. MOMO -->
					        <div class="form-check p-3 border rounded" style="cursor: pointer;">
					            <input class="form-check-input" type="radio" name="paymentMethod" 
					                   id="momo" value="MOMO" disabled>
					            <label class="form-check-label w-100 text-muted" for="momo">
					                <div class="d-flex align-items-center">
					                    <i class="bi bi-wallet2 fs-2 me-3"></i>
					                    <div>
					                        <strong class="d-block">Ví MoMo</strong>
					                        <small>Đang phát triển</small>
					                    </div>
					                </div>
					            </label>
					        </div>
                        </div>
                    </div>
                </div>

                <!-- CỘT PHẢI: ĐƠN HÀNG -->
                <div class="col-md-5">
                    <div class="card sticky-top" style="top: 20px;">
                        <div class="card-header bg-info text-white">
                            <h5 class="mb-0"><i class="bi bi-receipt"></i> Đơn hàng của bạn</h5>
                        </div>
                        <div class="card-body">
                            
                            <!-- DANH SÁCH SẢN PHẨM -->
                            <div class="mb-3" style="max-height: 300px; overflow-y: auto;">
                                <c:forEach var="item" items="${cart}">
                                    <div class="d-flex mb-3 pb-3 border-bottom">
                                        <img src="/images/${item.hinhAnh}" 
                                             style="width: 60px; height: 60px; object-fit: cover;" 
                                             class="me-3"
                                             onerror="this.src='https://via.placeholder.com/60x60?text=No+Image'">
                                        <div class="flex-grow-1">
                                            <h6 class="mb-1">${item.tenSanPham}</h6>
                                            <small class="text-muted">
                                                <fmt:formatNumber value="${item.donGia}" type="number" groupingUsed="true"/> ₫ 
                                                x ${item.soLuong}
                                            </small>
                                            <div class="text-danger fw-bold">
                                                <fmt:formatNumber value="${item.thanhTien}" type="number" groupingUsed="true"/> ₫
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>

                            <hr>

                            <!-- TỔNG TIỀN -->
                            <div class="d-flex justify-content-between mb-2">
                                <span>Tạm tính:</span>
                                <strong>
                                    <fmt:formatNumber value="${tongTien}" type="number" groupingUsed="true"/> ₫
                                </strong>
                            </div>
                            <div class="d-flex justify-content-between mb-2">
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

                            <!-- NÚT ĐẶT HÀNG -->
                            <div class="d-grid gap-2">
                                <button type="submit" class="btn btn-success btn-lg">
                                    <i class="bi bi-check-circle"></i> Đặt hàng
                                </button>
                                <a href="/cart" class="btn btn-outline-secondary">
                                    <i class="bi bi-arrow-left"></i> Quay lại giỏ hàng
                                </a>
                            </div>

                            <div class="alert alert-warning mt-3 mb-0">
                                <small>
                                    <i class="bi bi-info-circle"></i>
                                    Bằng việc đặt hàng, bạn đồng ý với 
                                    <a href="#">Điều khoản sử dụng</a> của chúng tôi. 
                                </small>
                            </div>
                        </div>
                    </div>
                </div>

            </div>
        </form>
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
    <script>
	// Validate form trước khi submit
	function validateForm() {
	    const sdt = document.querySelector('input[name="soDienThoai"]').value;
	    const diaChi = document.querySelector('textarea[name="diaChiGiaoHang"]').value;
	    const paymentMethod = document.querySelector('input[name="paymentMethod"]: checked').value;
	
	    // Kiểm tra SĐT
	    if (sdt.trim() === '') {
	        alert('❌ Vui lòng nhập số điện thoại! ');
	        return false;
	    }
	
	    // Kiểm tra địa chỉ
	    if (diaChi.trim() === '') {
	        alert('❌ Vui lòng nhập địa chỉ giao hàng!');
	        return false;
	    }
	
	    // Thông báo xác nhận theo phương thức
	    let confirmMessage = '🛒 Xác nhận đặt hàng?\n\n';
	    
	    switch(paymentMethod) {
	        case 'COD':
	            confirmMessage += '💵 Phương thức:  Thanh toán khi nhận hàng (COD)\n';
	            confirmMessage += '✅ Bạn sẽ thanh toán tiền mặt cho shipper khi nhận hàng. ';
	            break;
	        
	        case 'QRCODE':
	            confirmMessage += '📱 Phương thức:  Quét mã QR ngân hàng\n';
	            confirmMessage += '✅ Bạn sẽ được chuyển đến trang hiển thị mã QR để thanh toán.';
	            break;
	        
	        case 'MOMO':
	            confirmMessage += '💳 Phương thức:  Ví MoMo\n';
	            confirmMessage += '➡️ Bạn sẽ được chuyển đến trang MoMo để thanh toán.';
	            break;
	    }
	
	    return confirm(confirmMessage);
	}
	</script>
</body>
</html>