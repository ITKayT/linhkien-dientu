<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý người dùng - Admin</title>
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
            color: white ! important;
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
            color: white ! important;
            margin-right: 10px;
        }
        .status-badge {
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-weight: 500;
        }
        .status-active {
            background: #28a745;
            color: #fff;
        }
        .status-locked {
            background:  #dc3545;
            color: #fff;
        }
        .stat-card {
            border-left: 4px solid;
            transition: transform 0.2s;
        }
        .stat-card:hover {
            transform: translateY(-5px);
        }
        
        /* ✅ Thống nhất chiều cao Search & Filter */
        .search-filter-row input.form-control,
        .search-filter-row .btn,
        .search-filter-row .btn-group .btn {
            height: 42px !important;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .search-filter-row .btn-group {
            height:  42px;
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
                    <i class="bi bi-people"></i> Quản lý người dùng
                </h2>
            </div>

            <!-- THỐNG KÊ -->
            <div class="row mb-4">
                <div class="col-md-4 mb-3">
                    <div class="card stat-card" style="border-left-color: #007bff;">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h6 class="text-muted mb-2">Tổng người dùng</h6>
                                    <h3 class="mb-0">${totalUsers}</h3>
                                </div>
                                <i class="bi bi-people fs-1 text-primary"></i>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 mb-3">
                    <div class="card stat-card" style="border-left-color: #28a745;">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h6 class="text-muted mb-2">Đang hoạt động</h6>
                                    <h3 class="mb-0 text-success">${activeUsers}</h3>
                                </div>
                                <i class="bi bi-check-circle fs-1 text-success"></i>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 mb-3">
                    <div class="card stat-card" style="border-left-color: #dc3545;">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h6 class="text-muted mb-2">Bị khóa</h6>
                                    <h3 class="mb-0 text-danger">${lockedUsers}</h3>
                                </div>
                                <i class="bi bi-x-circle fs-1 text-danger"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- SEARCH & FILTER -->
            <div class="card mb-4">
                <div class="card-body">
                    <div class="row search-filter-row align-items-center">
                        <!-- SEARCH -->
                        <div class="col-md-5 mb-3 mb-md-0">
                            <form action="/admin/users" method="get" class="d-flex gap-2">
                                <input type="text" 
                                       name="search" 
                                       class="form-control" 
                                       placeholder="Tìm kiếm theo tên hoặc email..."
                                       value="${currentSearch}">
                                <button type="submit" class="btn btn-primary">
                                    <i class="bi bi-search"></i> Tìm
                                </button>
                                <c:if test="${not empty currentSearch}">
                                    <a href="/admin/users" class="btn btn-secondary">
                                        <i class="bi bi-x"></i>
                                    </a>
                                </c:if>
                            </form>
                        </div>
                        
                        <!-- FILTER -->
                        <div class="col-md-7">
                            <div class="btn-group w-100" role="group">
                                <a href="/admin/users" 
                                   class="btn ${empty currentStatus ? 'btn-primary' : 'btn-outline-primary'}">
                                    Tất cả
                                </a>
                                <a href="/admin/users?status=active" 
                                   class="btn ${currentStatus eq 'active' ? 'btn-success' : 'btn-outline-success'}">
                                    <i class="bi bi-check-circle"></i> Hoạt động
                                </a>
                                <a href="/admin/users?status=locked" 
                                   class="btn ${currentStatus eq 'locked' ?  'btn-danger' : 'btn-outline-danger'}">
                                    <i class="bi bi-x-circle"></i> Bị khóa
                                </a>
                            </div>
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
                                    <th>ID</th>
                                    <th>Họ tên</th>
                                    <th>Email</th>
                                    <th>Tên tài khoản</th>
                                    <th>Số điện thoại</th>
                                    <th>Trạng thái</th>
                                    <th>Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="user" items="${users. content}">
                                    <tr>
                                        <td><strong>#${user.maNguoiDung}</strong></td>
                                        <td>
                                            <i class="bi bi-person-circle"></i>
                                            ${user.tenNguoiDung}
                                        </td>
                                        <td>
                                            <i class="bi bi-envelope"></i>
                                            ${user.email}
                                        </td>
                                        <td>
                                            <code>${user.tenTaiKhoan}</code>
                                        </td>
                                        <td>
                                            <i class="bi bi-telephone"></i>
                                            ${user.soDienThoai}
                                        </td>
                                        <td>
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
                                        </td>
                                        <td>
                                            <a href="/admin/users/${user.maNguoiDung}" 
                                               class="btn btn-sm btn-primary">
                                                <i class="bi bi-eye"></i> Chi tiết
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>
                                
                                <c:if test="${users.totalElements == 0}">
                                    <tr>
                                        <td colspan="7" class="text-center py-4">
                                            <i class="bi bi-inbox fs-1 text-muted"></i>
                                            <p class="text-muted mt-2">
                                                <c:choose>
                                                    <c:when test="${not empty currentSearch}">
                                                        Không tìm thấy người dùng với từ khóa "<strong>${currentSearch}</strong>"
                                                    </c:when>
                                                    <c:otherwise>
                                                        Chưa có người dùng nào
                                                    </c:otherwise>
                                                </c:choose>
                                            </p>
                                        </td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>

                    <!-- PAGINATION -->
                    <c:if test="${users.totalPages > 1}">
                        <nav class="mt-4">
                            <ul class="pagination justify-content-center">
                                <c:forEach begin="0" end="${users.totalPages - 1}" var="i">
                                    <li class="page-item ${i == currentPage ? 'active' : ''}">
                                        <a class="page-link" 
                                           href="/admin/users?page=${i}${not empty currentStatus ? '&status='.concat(currentStatus) : ''}${not empty currentSearch ? '&search='.concat(currentSearch) : ''}">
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