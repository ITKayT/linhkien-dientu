<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Thanh toán QR Code - Linh Kiện Store</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        .qr-container {
            animation: fadeIn 0.5s;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform:  scale(0.9); }
            to { opacity:  1; transform: scale(1); }
        }
        .countdown {
            font-size: 1.5rem;
            font-weight: bold;
            color:  #dc3545;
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
        </div>
    </nav>

    <!-- QR CODE PAYMENT -->
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-8">
                
                <!-- HEADER -->
                <div class="text-center mb-4">
                    <h2><i class="bi bi-qr-code"></i> Thanh toán bằng QR Code</h2>
                    <p class="text-muted">Quét mã QR bằng ứng dụng ngân hàng để thanh toán</p>
                </div>

                <div class="row">
                    
                    <!-- CỘT TRÁI:  QR CODE -->
                    <div class="col-md-6">
                        <div class="card qr-container shadow-lg">
                            <div class="card-body text-center p-4">
                                <h5 class="mb-3">
                                    <i class="bi bi-phone"></i> Quét mã QR này
                                </h5>
                                
                                <!-- QR CODE IMAGE -->
                                <img src="${qrCodeURL}" 
                                     alt="QR Code" 
                                     class="img-fluid mb-3" 
                                     style="max-width: 300px; border:  3px solid #007bff; border-radius: 10px;">

                                <div class="alert alert-info">
                                    <i class="bi bi-info-circle"></i>
                                    Mở app ngân hàng → Chức năng quét QR → Quét mã này
                                </div>

                                <!-- COUNTDOWN (Optional) -->
                                <div class="mt-3">
                                    <small class="text-muted">Thời gian còn lại: </small>
                                    <div class="countdown" id="countdown">15:00</div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- CỘT PHẢI: THÔNG TIN -->
                    <div class="col-md-6">
                        
                        <!-- THÔNG TIN ĐƠN HÀNG -->
                        <div class="card mb-3">
                            <div class="card-header bg-primary text-white">
                                <h6 class="mb-0">
                                    <i class="bi bi-receipt"></i> Thông tin đơn hàng
                                </h6>
                            </div>
                            <div class="card-body">
                                <p class="mb-2">
                                    <strong>Mã đơn hàng: </strong> #${order.maDonHang}
                                </p>
                                <p class="mb-2">
                                    <strong>Số tiền cần thanh toán:</strong><br>
                                    <span class="text-danger fs-4">
                                        <fmt:formatNumber value="${order.tongTien}" type="number" groupingUsed="true"/> ₫
                                    </span>
                                </p>
                                <p class="mb-0">
                                    <strong>Nội dung chuyển khoản:</strong><br>
                                    <code>${transferDescription}</code>
                                </p>
                            </div>
                        </div>

                        <!-- THÔNG TIN NGÂN HÀNG -->
                        <div class="card mb-3">
                            <div class="card-header bg-success text-white">
                                <h6 class="mb-0">
                                    <i class="bi bi-bank"></i> Thông tin tài khoản
                                </h6>
                            </div>
                            <div class="card-body">
                                <p class="mb-1"><strong>Ngân hàng:</strong> ${bankInfo.bankName}</p>
                                <p class="mb-1"><strong>Số tài khoản:</strong> ${bankInfo.accountNo}</p>
                                <p class="mb-0"><strong>Chủ tài khoản: </strong> ${bankInfo.accountName}</p>
                            </div>
                        </div>

                        <!-- HƯỚNG DẪN -->
                        <div class="card">
                            <div class="card-header bg-info text-white">
                                <h6 class="mb-0">
                                    <i class="bi bi-lightbulb"></i> Hướng dẫn
                                </h6>
                            </div>
                            <div class="card-body">
                                <ol class="mb-0 ps-3">
                                    <li>Mở ứng dụng ngân hàng trên điện thoại</li>
                                    <li>Chọn chức năng <strong>Quét mã QR</strong></li>
                                    <li>Quét mã QR bên trái</li>
                                    <li>Kiểm tra thông tin và xác nhận chuyển khoản</li>
                                    <li>Chờ admin xác nhận thanh toán</li>
                                </ol>
                            </div>
                        </div>

                        <!-- BUTTONS -->
                        <div class="d-grid gap-2 mt-3">
                            <button class="btn btn-success" onclick="checkPaymentStatus()">
                                <i class="bi bi-arrow-clockwise"></i> Tôi đã thanh toán
                            </button>
                            <a href="/orders/${order.maDonHang}" class="btn btn-outline-primary">
                                <i class="bi bi-eye"></i> Xem chi tiết đơn hàng
                            </a>
                            <a href="/" class="btn btn-outline-secondary">
                                <i class="bi bi-house"></i> Về trang chủ
                            </a>
                        </div>

                    </div>

                </div>

                <!-- CẢNH BÁO -->
                <div class="alert alert-warning mt-4">
                    <h6 class="alert-heading">
                        <i class="bi bi-exclamation-triangle"></i> Lưu ý quan trọng: 
                    </h6>
                    <ul class="mb-0">
                        <li>Vui lòng chuyển khoản <strong>ĐÚNG số tiền</strong> và <strong>ĐÚNG nội dung</strong></li>
                        <li>Đơn hàng sẽ được xử lý sau khi admin xác nhận thanh toán</li>
                        <li>Thời gian xác nhận: 1-24 giờ (giờ hành chính)</li>
                        <li>Nếu chuyển sai thông tin, vui lòng liên hệ hotline: <strong>0123456789</strong></li>
                    </ul>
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
    <script>
        // Countdown timer (15 phút)
        let timeLeft = 900; // 15 phút = 900 giây
        
        function updateCountdown() {
            const minutes = Math.floor(timeLeft / 60);
            const seconds = timeLeft % 60;
            document.getElementById('countdown').textContent = 
                `${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`;
            
            if (timeLeft > 0) {
                timeLeft--;
                setTimeout(updateCountdown, 1000);
            } else {
                alert('Hết thời gian thanh toán!  Vui lòng đặt hàng lại.');
            }
        }
        
        updateCountdown();

        // Kiểm tra trạng thái thanh toán
        function checkPaymentStatus() {
            alert('Đơn hàng của bạn đang chờ admin xác nhận thanh toán.\nBạn có thể theo dõi tại trang "Đơn hàng của tôi".');
            window.location.href = '/orders/${order.maDonHang}';
        }
    </script>
</body>
</html>