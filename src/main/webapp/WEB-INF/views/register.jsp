<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<! DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Đăng ký tài khoản - Linh Kiện Store</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        body {
            background:  linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            padding: 20px 0;
        }
        . register-card {
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            border: none;
        }
        .card-header {
            border-radius: 15px 15px 0 0 !important;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%) !important;
        }
        .form-control: focus {
            border-color:  #667eea;
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
        }
        .btn-register {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            padding: 12px;
            font-weight: 600;
            transition: transform 0.2s;
        }
        .btn-register:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
        .password-strength {
            height: 5px;
            border-radius: 3px;
            margin-top: 5px;
            transition: all 0.3s;
        }
        .input-group-text {
            background: transparent;
            border-right: none;
        }
        .form-control {
            border-left: none;
        }
        .input-group: focus-within .input-group-text {
            border-color: #667eea;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-7 col-lg-6">
                <div class="card register-card">
                    <div class="card-header text-white text-center py-4">
                        <i class="bi bi-person-plus-fill fs-1"></i>
                        <h3 class="mb-0 mt-2">ĐĂNG KÝ TÀI KHOẢN</h3>
                        <small>Tạo tài khoản mới tại Linh Kiện Store</small>
                    </div>
                    <div class="card-body p-4">
                        
                        <!-- ERROR MESSAGE -->
                        <% if (request. getAttribute("error") != null) { %>
                            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                <i class="bi bi-exclamation-triangle-fill"></i>
                                ${error}
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                        <% } %>
                        
                        <form action="/auth/register" method="post" onsubmit="return validateForm()" id="registerForm">
                            
                            <!-- HỌ TÊN -->
                            <div class="mb-3">
                                <label class="form-label">
                                    <i class="bi bi-person"></i> Họ tên 
                                    <span class="text-danger">*</span>
                                </label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="bi bi-person-fill text-muted"></i></span>
                                    <input type="text" name="hoten" class="form-control" 
                                           placeholder="Nguyễn Văn A" required>
                                </div>
                            </div>
                            
                            <!-- TÊN ĐĂNG NHẬP -->
                            <div class="mb-3">
                                <label class="form-label">
                                    <i class="bi bi-at"></i> Tên đăng nhập 
                                    <span class="text-danger">*</span>
                                </label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="bi bi-person-badge text-muted"></i></span>
                                    <input type="text" name="username" class="form-control" 
                                           pattern="[a-zA-Z0-9_]{3,20}" 
                                           title="3-20 ký tự, chỉ chữ cái, số và _"
                                           placeholder="username123" required>
                                </div>
                                <small class="text-muted">
                                    <i class="bi bi-info-circle"></i> 3-20 ký tự, chỉ chữ cái, số và dấu _
                                </small>
                            </div>
                            
                            <!-- EMAIL -->
                            <div class="mb-3">
                                <label class="form-label">
                                    <i class="bi bi-envelope"></i> Email 
                                    <span class="text-danger">*</span>
                                </label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="bi bi-envelope-fill text-muted"></i></span>
                                    <input type="email" name="email" class="form-control" 
                                           placeholder="email@example.com" required>
                                </div>
                            </div>
                            
                            <div class="row">
                                <!-- SỐ ĐIỆN THOẠI -->
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">
                                        <i class="bi bi-telephone"></i> Số điện thoại
                                    </label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="bi bi-phone text-muted"></i></span>
                                        <input type="text" name="sdt" class="form-control" 
                                               pattern="[0-9]{10,11}" 
                                               title="Số điện thoại 10-11 chữ số"
                                               placeholder="0123456789">
                                    </div>
                                </div>
                                
                                <!-- ĐỊA CHỈ -->
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">
                                        <i class="bi bi-geo-alt"></i> Địa chỉ
                                    </label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="bi bi-house text-muted"></i></span>
                                        <input type="text" name="diachi" class="form-control" 
                                               placeholder="TP. HCM">
                                    </div>
                                </div>
                            </div>
                            
                            <!-- MẬT KHẨU -->
                            <div class="mb-3">
                                <label class="form-label">
                                    <i class="bi bi-lock"></i> Mật khẩu 
                                    <span class="text-danger">*</span>
                                </label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="bi bi-lock-fill text-muted"></i></span>
                                    <input type="password" id="password" name="password" class="form-control" 
                                           placeholder="••••••••" 
                                           oninput="checkPasswordStrength()" required>
                                    <button class="btn btn-outline-secondary" type="button" onclick="togglePassword('password')">
                                        <i class="bi bi-eye" id="togglePasswordIcon"></i>
                                    </button>
                                </div>
                                <div id="passwordStrength" class="password-strength"></div>
                                <small class="text-muted">
                                    <i class="bi bi-shield-check"></i> Tối thiểu 6 ký tự (Sẽ được mã hóa MD5)
                                </small>
                            </div>
                            
                            <!-- XÁC NHẬN MẬT KHẨU -->
                            <div class="mb-4">
                                <label class="form-label">
                                    <i class="bi bi-lock-fill"></i> Xác nhận mật khẩu 
                                    <span class="text-danger">*</span>
                                </label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="bi bi-lock-fill text-muted"></i></span>
                                    <input type="password" id="confirmPassword" name="confirmPassword" class="form-control" 
                                           placeholder="••••••••" 
                                           oninput="checkPasswordMatch()" required>
                                    <button class="btn btn-outline-secondary" type="button" onclick="togglePassword('confirmPassword')">
                                        <i class="bi bi-eye" id="toggleConfirmPasswordIcon"></i>
                                    </button>
                                </div>
                                <small id="passwordMatch" class="text-muted"></small>
                            </div>
                            
                            <!-- BUTTON ĐĂNG KÝ -->
                            <button type="submit" class="btn btn-primary btn-register w-100">
                                <i class="bi bi-person-plus"></i> Đăng ký tài khoản
                            </button>
                        </form>
                        
                        <hr class="my-4">
                        
                        <!-- ĐĂNG NHẬP -->
                        <div class="text-center">
                            <p class="mb-0">
                                Đã có tài khoản?  
                                <a href="/auth/login" class="text-decoration-none fw-bold">
                                    <i class="bi bi-box-arrow-in-right"></i> Đăng nhập ngay
                                </a>
                            </p>
                        </div>
                    </div>
                </div>
                
                <!-- BACK TO HOME -->
                <div class="text-center mt-3">
                    <a href="/" class="btn btn-light">
                        <i class="bi bi-house"></i> Về trang chủ
                    </a>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Toggle show/hide password
        function togglePassword(fieldId) {
            const field = document.getElementById(fieldId);
            const icon = document.getElementById('toggle' + fieldId.charAt(0).toUpperCase() + fieldId.slice(1) + 'Icon');
            
            if (field.type === 'password') {
                field. type = 'text';
                icon.classList.remove('bi-eye');
                icon.classList. add('bi-eye-slash');
            } else {
                field.type = 'password';
                icon.classList.remove('bi-eye-slash');
                icon.classList.add('bi-eye');
            }
        }
        
        // Check password strength
        function checkPasswordStrength() {
            const password = document.getElementById('password').value;
            const strengthBar = document.getElementById('passwordStrength');
            
            let strength = 0;
            if (password.length >= 6) strength++;
            if (password.length >= 10) strength++;
            if (/[a-z]/.test(password) && /[A-Z]/. test(password)) strength++;
            if (/[0-9]/.test(password)) strength++;
            if (/[^a-zA-Z0-9]/.test(password)) strength++;
            
            if (password.length === 0) {
                strengthBar.style.width = '0%';
                strengthBar.style.background = '';
            } else if (strength <= 2) {
                strengthBar.style.width = '33%';
                strengthBar.style.background = '#dc3545';
            } else if (strength <= 4) {
                strengthBar.style.width = '66%';
                strengthBar.style.background = '#ffc107';
            } else {
                strengthBar.style.width = '100%';
                strengthBar.style.background = '#28a745';
            }
        }
        
        // Check password match
        function checkPasswordMatch() {
            const password = document. getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            const matchText = document.getElementById('passwordMatch');
            
            if (confirmPassword === '') {
                matchText.textContent = '';
                matchText.className = 'text-muted';
            } else if (password === confirmPassword) {
                matchText.innerHTML = '<i class="bi bi-check-circle-fill text-success"></i> Mật khẩu khớp';
                matchText. className = 'text-success';
            } else {
                matchText.innerHTML = '<i class="bi bi-x-circle-fill text-danger"></i> Mật khẩu không khớp';
                matchText.className = 'text-danger';
            }
        }
        
        // Validate form
        function validateForm() {
            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            
            if (password.length < 6) {
                alert('❌ Mật khẩu phải có ít nhất 6 ký tự! ');
                return false;
            }
            
            if (password !== confirmPassword) {
                alert('❌ Mật khẩu xác nhận không khớp!');
                return false;
            }
            
            return true;
        }
    </script>
</body>
</html>