<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Linh Kiện Điện Tử Store</title>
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
                        <a class="nav-link active" href="/">
                            <i class="bi bi-house"></i> Trang chủ
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="/cart">
                            <i class="bi bi-cart"></i> Giỏ hàng
                        </a>
                    </li>
                    <c:if test="${nguoiDung != null}">
				        <li class="nav-item">
				            <a class="nav-link" href="/orders">
				                <i class="bi bi-list-ul"></i> Đơn hàng của tôi
				            </a>
				        </li>
				    </c:if>
                </ul>
                
                <!-- USER INFO -->
                <div class="d-flex align-items-center">
                    <c:choose>
                        <c:when test="${nguoiDung != null}">
                            <span class="text-white me-3">
                                <i class="bi bi-person-circle"></i> 
                                Xin chào, <strong>${nguoiDung.tenNguoiDung}</strong>! 
                            </span>
                            <a href="/auth/logout" class="btn btn-sm btn-outline-light">
                                <i class="bi bi-box-arrow-right"></i> Đăng xuất
                            </a>
                        </c:when>
                        <c:otherwise>
                            <a href="/auth/login" class="btn btn-sm btn-outline-light me-2">
                                <i class="bi bi-box-arrow-in-right"></i> Đăng nhập
                            </a>
                            <a href="/auth/register" class="btn btn-sm btn-success">
                                <i class="bi bi-person-plus"></i> Đăng ký
                            </a>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </nav>

    <!-- MAIN CONTENT -->
    <div class="container">
        <div class="row">
            
            <!-- SIDEBAR:  DANH MỤC LOẠI -->
            <div class="col-md-3">
                <div class="card mb-4">
                    <div class="card-header bg-primary text-white">
                        <h5 class="mb-0">
                            <i class="bi bi-list"></i> Danh mục
                        </h5>
                    </div>
                    <div class="list-group list-group-flush">
                        <a href="/" class="list-group-item list-group-item-action ${cateId == null && keyword == null ? 'active' :  ''}">
                            <i class="bi bi-grid"></i> Tất cả sản phẩm
                        </a>
                        <c:forEach var="loai" items="${dsLoai}">
                            <a href="/?cateId=${loai. maLoaiSanPham}" 
                               class="list-group-item list-group-item-action ${cateId == loai.maLoaiSanPham ? 'active' : ''}">
                                <i class="bi bi-tag"></i> ${loai.tenLoaiSanPham}
                            </a>
                        </c:forEach>
                    </div>
                </div>
                
                <!-- TÌM KIẾM -->
                <div class="card">
                    <div class="card-header bg-secondary text-white">
                        <h5 class="mb-0">
                            <i class="bi bi-search"></i> Tìm kiếm
                        </h5>
                    </div>
                    <div class="card-body">
                        <form action="/" method="get">
                            <div class="input-group">
                                <input type="text" name="keyword" class="form-control" 
                                       placeholder="Nhập tên sản phẩm..." 
                                       value="${keyword}">
                                <button class="btn btn-primary" type="submit">
                                    <i class="bi bi-search"></i>
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>

            <!-- DANH SÁCH SẢN PHẨM -->
            <div class="col-md-9">
                
                <!-- TIÊU ĐỀ -->
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h4>
                        <c:choose>
                            <c:when test="${keyword != null}">
                                <i class="bi bi-search"></i> Kết quả tìm kiếm: "${keyword}"
                            </c:when>
                            <c:when test="${cateId != null}">
                                <i class="bi bi-tag"></i> Sản phẩm theo danh mục
                            </c:when>
                            <c:otherwise>
                                <i class="bi bi-grid"></i> Tất cả sản phẩm
                            </c:otherwise>
                        </c:choose>
                    </h4>
                    <span class="badge bg-info">Tổng: ${dsSanPham.totalElements} sản phẩm</span>
                </div>

                <!-- GRID SẢN PHẨM -->
                <div class="row">
                    <c:choose>
                        <c:when test="${dsSanPham.content.size() > 0}">
                            <c:forEach var="sp" items="${dsSanPham.content}">
                                <div class="col-md-4 mb-4">
                                    <div class="card h-100 shadow-sm">
                                        <img src="/images/${sp.hinhAnh}" 
                                             class="card-img-top" 
                                             alt="${sp.tenSanPham}"
                                             style="height:  200px; object-fit:  cover;"
                                             onerror="this.src='https://via.placeholder.com/200x200? text=No+Image'">
                                        <div class="card-body d-flex flex-column">
                                            <h6 class="card-title">${sp.tenSanPham}</h6>
                                            <p class="card-text text-muted small flex-grow-1">
                                                ${sp.moTa != null && sp.moTa.length() > 80 ? sp.moTa. substring(0, 80).concat('...') : sp.moTa}
                                            </p>
                                            <div class="mt-auto">
                                                <p class="card-text mb-2">
                                                    <strong class="text-danger fs-5">
                                                        <fmt:formatNumber value="${sp.donGia}" type="number" groupingUsed="true"/> ₫
                                                    </strong>
                                                </p>
                                                <div class="d-grid gap-2">
                                                    <form action="/cart/add" method="post" class="d-inline">
										                <input type="hidden" name="maSanPham" value="${sp.maSanPham}">
										                <input type="hidden" name="soLuong" value="1">
										                <button type="submit" class="btn btn-primary btn-sm w-100">
										                    <i class="bi bi-cart-plus"></i> Thêm vào giỏ
										                </button>
										            </form>
                                                    <a href="/san-pham/${sp.maSanPham}" class="btn btn-outline-secondary btn-sm">
										                <i class="bi bi-eye"></i> Chi tiết
										            </a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <div class="col-12">
                                <div class="alert alert-warning text-center">
                                    <i class="bi bi-exclamation-triangle fs-1 d-block mb-3"></i>
                                    <h5>Không tìm thấy sản phẩm nào!</h5>
                                    <p class="mb-0">
                                        <a href="/" class="btn btn-primary">
                                            <i class="bi bi-arrow-left"></i> Quay lại trang chủ
                                        </a>
                                    </p>
                                </div>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>

                <!-- PHÂN TRANG -->
                <c:if test="${dsSanPham.totalPages > 1}">
                    <nav aria-label="Page navigation">
                        <ul class="pagination justify-content-center">
                            <!-- Previous -->
                            <li class="page-item ${dsSanPham.first ?  'disabled' : ''}">
                                <a class="page-link" 
                                   href="? page=${dsSanPham. number - 1}${keyword != null ? '&keyword='.concat(keyword) : ''}${cateId != null ? '&cateId='.concat(cateId) : ''}">
                                    <i class="bi bi-chevron-left"></i> Trước
                                </a>
                            </li>

                            <!-- Page numbers -->
                            <c:forEach begin="0" end="${dsSanPham.totalPages - 1}" var="i">
                                <li class="page-item ${i == dsSanPham.number ?  'active' : ''}">
                                    <a class="page-link" 
                                       href="?page=${i}${keyword != null ? '&keyword='.concat(keyword) : ''}${cateId != null ?  '&cateId='.concat(cateId) : ''}">
                                        ${i + 1}
                                    </a>
                                </li>
                            </c:forEach>

                            <!-- Next -->
                            <li class="page-item ${dsSanPham.last ? 'disabled' : ''}">
                                <a class="page-link" 
                                   href="?page=${dsSanPham.number + 1}${keyword != null ? '&keyword='.concat(keyword) : ''}${cateId != null ? '&cateId='. concat(cateId) : ''}">
                                    Sau <i class="bi bi-chevron-right"></i>
                                </a>
                            </li>
                        </ul>
                        
                        <p class="text-center text-muted">
                            Trang ${dsSanPham.number + 1} / ${dsSanPham.totalPages}
                        </p>
                    </nav>
                </c:if>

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