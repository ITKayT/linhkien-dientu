<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Quản lý sản phẩm - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        .sidebar {
            min-height: 100vh;
            background:   linear-gradient(135deg, #667eea 0%, #764ba2 100%);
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
            color: white !  important;
            margin-right: 10px;
        }
        .product-img {
            width: 60px;
            height: 60px;
            max-width: 60px;
            max-height:  60px;
            object-fit:   cover;
            border-radius:   5px;
        }
        .btn-action {
            padding: 0.25rem 0.5rem;
            font-size: 0.875rem;
        }
        .badge a {
            opacity: 0.8;
            transition: opacity 0.2s;
        }
        .badge a:hover {
            opacity: 1;
        }
        .align-items-end {
            align-items: flex-end !important;
        }
        .text-limit {
        max-width: 250px;
        display: -webkit-box;
        -webkit-line-clamp: 5;
        -webkit-box-orient: vertical;
        overflow: hidden;
        text-overflow: ellipsis;
        white-space: normal;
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
                <a class="nav-link active" href="/admin/products">
                    <i class="bi bi-box-seam"></i> Quản lý sản phẩm
                </a>
                <a class="nav-link" href="/admin/orders">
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
                    <i class="bi bi-box-seam"></i> Quản lý sản phẩm
                </h2>
                <div class="d-flex gap-2">
                    <a href="/admin/categories" class="btn btn-outline-primary">
                        <i class="bi bi-folder"></i> Quản lý loại SP
                    </a>
                    <a href="/admin/manufacturers" class="btn btn-outline-success">
                        <i class="bi bi-building"></i> Quản lý NSX
                    </a>
                    <a href="/admin/products/add" class="btn btn-primary">
                        <i class="bi bi-plus-circle"></i> Thêm sản phẩm
                    </a>
                </div>
            </div>

            <!-- ALERTS -->
            <c:if test="${param.success == 'add'}">
                <div class="alert alert-success alert-dismissible fade show">
                    <i class="bi bi-check-circle"></i> Thêm sản phẩm thành công!
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>
            <c:if test="${param.success == 'edit'}">
                <div class="alert alert-success alert-dismissible fade show">
                    <i class="bi bi-check-circle"></i> Sửa sản phẩm thành công!
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>
            <c:if test="${param.success == 'delete'}">
                <div class="alert alert-success alert-dismissible fade show">
                    <i class="bi bi-check-circle"></i> Xóa sản phẩm thành công!
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>
            <c:if test="${param.error != null}">
                <div class="alert alert-danger alert-dismissible fade show">
                    <i class="bi bi-exclamation-triangle"></i> Có lỗi xảy ra!
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <!-- SEARCH & FILTER -->
            <div class="card mb-4">
                <div class="card-header bg-light">
                    <h5 class="mb-0">
                        <i class="bi bi-funnel"></i> Tìm kiếm & Lọc sản phẩm
                    </h5>
                </div>
                <div class="card-body">
                    <form action="/admin/products" method="get" class="row g-3 align-items-end">
                        
                        <!-- SEARCH -->
                        <div class="col-md-3">
                            <label class="form-label">
                                <i class="bi bi-search"></i> Tìm kiếm
                            </label>
                            <input type="text" 
                                   name="keyword" 
                                   class="form-control" 
                                   placeholder="Nhập tên sản phẩm..."
                                   value="${keyword}">
                        </div>

                        <!-- FILTER LOẠI SẢN PHẨM -->
                        <div class="col-md-2">
                            <label class="form-label">
                                <i class="bi bi-folder"></i> Loại sản phẩm
                            </label>
                            <select name="categoryId" class="form-select">
                                <option value="">-- Tất cả --</option>
                                <c:forEach var="category" items="${categories}">
                                    <option value="${category.maLoaiSanPham}" 
                                            ${currentCategoryId == category.maLoaiSanPham ? 'selected' : ''}>
                                        ${category. tenLoaiSanPham}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <!-- FILTER NHÀ SẢN XUẤT -->
                        <div class="col-md-2">
                            <label class="form-label">
                                <i class="bi bi-building"></i> Nhà sản xuất
                            </label>
                            <select name="manufacturerId" class="form-select">
                                <option value="">-- Tất cả --</option>
                                <c:forEach var="manufacturer" items="${manufacturers}">
                                    <option value="${manufacturer.maNSX}" 
                                            ${currentManufacturerId == manufacturer.maNSX ? 'selected' : ''}>
                                        ${manufacturer.tenNSX}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <!-- SORT GIÁ -->
                        <div class="col-md-2">
                            <label class="form-label">
                                <i class="bi bi-sort-numeric-down"></i> Sắp xếp giá
                            </label>
                            <select name="sort" class="form-select">
                                <option value="">-- Mặc định --</option>
                                <option value="price_asc" ${currentSort == 'price_asc' ? 'selected' : ''}>
                                    Giá tăng dần
                                </option>
                                <option value="price_desc" ${currentSort == 'price_desc' ? 'selected' : ''}>
                                    Giá giảm dần
                                </option>
                            </select>
                        </div>

                        <!-- BUTTONS -->
                        <div class="col-md-3">
                            <div class="d-flex gap-2">
                                <button type="submit" class="btn btn-primary flex-fill">
                                    <i class="bi bi-funnel-fill"></i> Lọc
                                </button>
                                <a href="/admin/products" class="btn btn-secondary">
                                    <i class="bi bi-x-circle"></i> Xóa
                                </a>
                            </div>
                        </div>

                    </form>

                    <!-- HIỂN THỊ FILTER ĐANG CHỌN -->
                    <c:if test="${not empty keyword or currentCategoryId != null or currentManufacturerId != null or not empty currentSort}">
                        <div class="mt-3 pt-3 border-top">
                            <div class="d-flex align-items-center gap-2 flex-wrap">
                                <span class="text-muted">
                                    <i class="bi bi-filter-circle"></i> Đang lọc:
                                </span>
                                
                                <c:if test="${not empty keyword}">
                                    <span class="badge bg-primary">
                                        <i class="bi bi-search"></i> "${keyword}"
                                        <a href="/admin/products?categoryId=${currentCategoryId}&manufacturerId=${currentManufacturerId}&sort=${currentSort}" 
                                           class="text-white text-decoration-none ms-1">×</a>
                                    </span>
                                </c:if>
                                
                                <c:if test="${currentCategoryId != null}">
                                    <span class="badge bg-info">
                                        <i class="bi bi-folder"></i> 
                                        <c:forEach var="cat" items="${categories}">
                                            <c:if test="${cat.maLoaiSanPham == currentCategoryId}">
                                                ${cat.tenLoaiSanPham}
                                            </c:if>
                                        </c:forEach>
                                        <a href="/admin/products? keyword=${keyword}&manufacturerId=${currentManufacturerId}&sort=${currentSort}" 
                                           class="text-white text-decoration-none ms-1">×</a>
                                    </span>
                                </c:if>
                                
                                <c:if test="${currentManufacturerId != null}">
                                    <span class="badge bg-success">
                                        <i class="bi bi-building"></i> 
                                        <c:forEach var="manu" items="${manufacturers}">
                                            <c:if test="${manu.maNSX == currentManufacturerId}">
                                                ${manu.tenNSX}
                                            </c:if>
                                        </c:forEach>
                                        <a href="/admin/products?keyword=${keyword}&categoryId=${currentCategoryId}&sort=${currentSort}" 
                                           class="text-white text-decoration-none ms-1">×</a>
                                    </span>
                                </c:if>
                                
                                <c:if test="${not empty currentSort}">
                                    <span class="badge bg-warning text-dark">
                                        <i class="bi bi-sort-numeric-down"></i> 
                                        ${currentSort == 'price_asc' ?   'Giá tăng dần' : 'Giá giảm dần'}
                                        <a href="/admin/products? keyword=${keyword}&categoryId=${currentCategoryId}&manufacturerId=${currentManufacturerId}" 
                                           class="text-dark text-decoration-none ms-1">×</a>
                                    </span>
                                </c:if>
                                
                                <a href="/admin/products" class="btn btn-sm btn-outline-secondary ms-2">
                                    <i class="bi bi-x-circle"></i> Xóa tất cả
                                </a>
                            </div>
                        </div>
                    </c:if>

                </div>
            </div>

            <!-- TABLE -->
            <div class="card">
                <div class="card-header bg-primary text-white">
                    <h5 class="mb-0">
                        <i class="bi bi-list"></i> Danh sách sản phẩm 
                        <span class="badge bg-light text-dark">${products.totalElements}</span>
                    </h5>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-hover mb-0">
                            <thead class="table-light">
                                <tr>
                                    <th>ID</th>
                                    <th>Hình ảnh</th>
                                    <th>Tên sản phẩm</th>
                                    <th>Loại</th>
                                    <th>NSX</th>
                                    <th class="text-end">Đơn giá</th>
                                    <th class="text-center">Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${products.content.size() > 0}">
                                        <c:forEach var="sp" items="${products.content}">
                                            <tr>
                                                <td>${sp. maSanPham}</td>
                                                <td>
                                                    <img src="/images/${sp.hinhAnh}" 
                                                         class="product-img" 
                                                         alt="${sp.tenSanPham}"
                                                         onerror="this.src='https://via.placeholder.com/60x60?text=No+Image'">
                                                </td>
                                                <td>
                                                    <div class="text-limit" title="${sp.tenSanPham}">
												        <strong>${sp.tenSanPham}</strong>
												    </div>
												
												    <c:if test="${sp.moTa != null && sp.moTa.length() > 0}">
												        <small class="text-muted">
												            <br>
												            ${sp.moTa.length() > 50 ? sp.moTa.substring(0, 50).concat('...') : sp.moTa}
												        </small>
												    </c:if>
                                                </td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${sp.loaiSanPham != null}">
                                                            <span class="badge bg-info">
                                                                ${sp.loaiSanPham.tenLoaiSanPham}
                                                            </span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="text-muted">--</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${sp.nhaSanXuat != null}">
                                                            ${sp.nhaSanXuat. tenNSX}
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="text-muted">--</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="text-end">
                                                    <strong class="text-danger">
                                                        <fmt:formatNumber value="${sp.donGia}" type="number" groupingUsed="true"/> ₫
                                                    </strong>
                                                </td>
                                                <td class="text-center">
                                                    <a href="/admin/products/edit/${sp.maSanPham}" 
                                                       class="btn btn-sm btn-warning btn-action me-1">
                                                        <i class="bi bi-pencil"></i>
                                                    </a>
                                                    <a href="/admin/products/delete/${sp.maSanPham}" 
                                                       class="btn btn-sm btn-danger btn-action"
                                                       onclick="return confirm('Bạn có chắc muốn xóa sản phẩm này? ')">
                                                        <i class="bi bi-trash"></i>
                                                    </a>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="7" class="text-center py-5 text-muted">
                                                <i class="bi bi-inbox display-4 d-block mb-3"></i>
                                                <h5>Không có sản phẩm nào! </h5>
                                                <c:if test="${not empty keyword or currentCategoryId != null or currentManufacturerId != null}">
                                                    <p>Thử thay đổi điều kiện lọc hoặc 
                                                        <a href="/admin/products">xóa bộ lọc</a>
                                                    </p>
                                                </c:if>
                                            </td>
                                        </tr>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- PAGINATION -->
                <c:if test="${products.totalPages > 1}">
                    <div class="card-footer">
                        <nav>
                            <ul class="pagination justify-content-center mb-0">
                                <!-- Previous -->
                                <li class="page-item ${products. first ? 'disabled' : ''}">
                                    <a class="page-link" 
                                       href="/admin/products?page=${products.number - 1}${not empty keyword ? '&keyword='.concat(keyword) : ''}${currentCategoryId != null ? '&categoryId='.concat(currentCategoryId) : ''}${currentManufacturerId != null ?  '&manufacturerId='.concat(currentManufacturerId) : ''}${not empty currentSort ?  '&sort='.concat(currentSort) : ''}">
                                        <i class="bi bi-chevron-left"></i> Trước
                                    </a>
                                </li>

                                <!-- Page numbers -->
                                <c:forEach begin="0" end="${products.totalPages - 1}" var="i">
                                    <li class="page-item ${i == products.number ? 'active' : ''}">
                                        <a class="page-link" 
                                           href="/admin/products?page=${i}${not empty keyword ? '&keyword='.concat(keyword) : ''}${currentCategoryId != null ? '&categoryId='.concat(currentCategoryId) : ''}${currentManufacturerId != null ? '&manufacturerId='.concat(currentManufacturerId) : ''}${not empty currentSort ? '&sort='. concat(currentSort) : ''}">
                                            ${i + 1}
                                        </a>
                                    </li>
                                </c:forEach>

                                <!-- Next -->
                                <li class="page-item ${products.last ? 'disabled' : ''}">
                                    <a class="page-link" 
                                       href="/admin/products?page=${products.number + 1}${not empty keyword ? '&keyword='. concat(keyword) : ''}${currentCategoryId != null ? '&categoryId='.concat(currentCategoryId) : ''}${currentManufacturerId != null ? '&manufacturerId='.concat(currentManufacturerId) : ''}${not empty currentSort ? '&sort='.concat(currentSort) : ''}">
                                        Sau <i class="bi bi-chevron-right"></i>
                                    </a>
                                </li>
                            </ul>
                        </nav>
                        <p class="text-center text-muted mt-2 mb-0">
                            Trang ${products.number + 1} / ${products.totalPages} 
                            (Tổng: ${products.totalElements} sản phẩm)
                        </p>
                    </div>
                </c:if>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>