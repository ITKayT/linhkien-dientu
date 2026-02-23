<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Đăng nhập - Linh Kiện Store</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
</head>
<body>
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-4">
                <div class="card">
                    <div class="card-header bg-primary text-white">
                        <h4 class="mb-0">ĐĂNG NHẬP</h4>
                    </div>
                    <div class="card-body">
                        
                        <!-- Success - Đăng ký thành công -->
                        <% if (request.getParameter("success") != null) { %>
                            <div class="alert alert-success alert-dismissible fade show" role="alert">
                                <i class="bi bi-check-circle-fill"></i>
                                Đăng ký thành công! Vui lòng đăng nhập.
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                        <% } %>
                        
                        <!-- Info - Đăng xuất thành công -->
                        <% if (request.getParameter("logout") != null) { %>
                            <div class="alert alert-info alert-dismissible fade show" role="alert">
                                <i class="bi bi-box-arrow-right"></i>
                                Bạn đã đăng xuất thành công!
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                        <% } %>
                        
                        <!-- Error - Đăng nhập thất bại -->
                        <% if (request.getAttribute("error") != null) { %>
                            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                <i class="bi bi-exclamation-triangle-fill"></i>
                                ${error}
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                        <% } %>
                        
                        <form action="/auth/login" method="post">
                            <div class="mb-3">
                                <label class="form-label">Tên đăng nhập / Email</label>
                                <input type="text" name="username" class="form-control" required>
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Mật khẩu</label>
                                <input type="password" name="password" class="form-control" required>
                            </div>
                            
                            <% if (request.getAttribute("requireCaptcha") != null) { %>
                                <div class="mb-3">
                                    <label class="form-label">Mã xác nhận</label>
                                    <img src="/auth/captcha" alt="CAPTCHA" class="img-fluid mb-2" 
                                         onclick="this.src='/auth/captcha? '+Math.random()" style="cursor:pointer;">
                                    <input type="text" name="captcha" class="form-control" 
                                           placeholder="Nhập mã trong hình (phân biệt hoa thường)" required>
                                    <small class="text-muted">Click vào hình để tải lại</small>
                                </div>
                            <% } %>
                            
                            <button type="submit" class="btn btn-primary w-100">Đăng nhập</button>
                        </form>
                        
                        <hr>
                        <div class="text-center">
                            <a href="/auth/register">Chưa có tài khoản? Đăng ký ngay</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>