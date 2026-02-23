<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
    <style>
        body {
            margin: 0;
            padding:  0;
            background: #f8f9fa;
        }
        .sidebar {
            min-height: 100vh;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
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
            color: white ! important;
            margin-right: 10px;
        }
        .stat-card {
            border-left: 4px solid;
            transition: all 0.3s;
            border-radius: 10px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow:  0 4px 12px rgba(0,0,0,0.15);
        }
        .stat-card .icon {
            font-size: 2.5rem;
            opacity: 0.8;
        }
        .chart-container {
            position: relative;
            height: 300px;
        }
        .product-img-small {
            width: 40px;
            height: 40px;
            object-fit:  cover;
            border-radius:  5px;
        }
        .status-badge {
            padding: 0.35rem 0.65rem;
            border-radius:  20px;
            font-size: 0.75rem;
            font-weight:  600;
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
                <a class="nav-link active" href="/admin">
                    <i class="bi bi-speedometer2"></i> Dashboard
                </a>
                <a class="nav-link" href="/admin/products">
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
            <div class="mb-4">
                <h2>
                    <i class="bi bi-speedometer2"></i> Dashboard
                </h2>
                <p class="text-muted">Tổng quan hệ thống</p>
            </div>

            <!-- THỐNG KÊ TỔNG QUAN -->
            <div class="row mb-4">
                <!-- TỔNG DOANH THU -->
                <div class="col-xl-3 col-md-6 mb-3">
                    <div class="card stat-card" style="border-left-color: #28a745;">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h6 class="text-muted mb-2 text-uppercase" style="font-size: 0.8rem;">
                                        Tổng doanh thu
                                    </h6>
                                    <h3 class="mb-0 text-success">
                                        <fmt:formatNumber value="${totalRevenue}" type="number" groupingUsed="true"/>₫
                                    </h3>
                                </div>
                                <i class="bi bi-currency-dollar icon text-success"></i>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- TỔNG ĐƠN HÀNG -->
                <div class="col-xl-3 col-md-6 mb-3">
                    <div class="card stat-card" style="border-left-color: #007bff;">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h6 class="text-muted mb-2 text-uppercase" style="font-size: 0.8rem;">
                                        Tổng đơn hàng
                                    </h6>
                                    <h3 class="mb-0 text-primary">${totalOrders}</h3>
                                </div>
                                <i class="bi bi-receipt icon text-primary"></i>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- TỔNG SẢN PHẨM -->
                <div class="col-xl-3 col-md-6 mb-3">
                    <div class="card stat-card" style="border-left-color: #ffc107;">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h6 class="text-muted mb-2 text-uppercase" style="font-size:  0.8rem;">
                                        Tổng sản phẩm
                                    </h6>
                                    <h3 class="mb-0 text-warning">${totalProducts}</h3>
                                </div>
                                <i class="bi bi-box-seam icon text-warning"></i>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- TỔNG NGƯỜI DÙNG -->
                <div class="col-xl-3 col-md-6 mb-3">
                    <div class="card stat-card" style="border-left-color: #6f42c1;">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h6 class="text-muted mb-2 text-uppercase" style="font-size: 0.8rem;">
                                        Tổng người dùng
                                    </h6>
                                    <h3 class="mb-0" style="color: #6f42c1;">${totalUsers}</h3>
                                </div>
                                <i class="bi bi-people icon" style="color: #6f42c1;"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- THỐNG KÊ ĐƠN HÀNG THEO TRẠNG THÁI -->
            <div class="row mb-4">
                <div class="col-lg-12">
                    <div class="card">
                        <div class="card-header bg-light">
                            <h5 class="mb-0">
                                <i class="bi bi-bar-chart"></i> Thống kê đơn hàng theo trạng thái
                            </h5>
                        </div>
                        <div class="card-body">
                            <div class="row text-center">
                                <div class="col-md-3">
                                    <div class="p-3 border-end">
                                        <i class="bi bi-clock-history fs-2 text-warning"></i>
                                        <h4 class="mt-2 mb-0">${pendingOrders}</h4>
                                        <p class="text-muted mb-0">Chờ xác nhận</p>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="p-3 border-end">
                                        <i class="bi bi-truck fs-2 text-primary"></i>
                                        <h4 class="mt-2 mb-0">${shippingOrders}</h4>
                                        <p class="text-muted mb-0">Đang giao</p>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="p-3 border-end">
                                        <i class="bi bi-check-circle fs-2 text-success"></i>
                                        <h4 class="mt-2 mb-0">${completedOrders}</h4>
                                        <p class="text-muted mb-0">Hoàn thành</p>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="p-3">
                                        <i class="bi bi-x-circle fs-2 text-danger"></i>
                                        <h4 class="mt-2 mb-0">${cancelledOrders}</h4>
                                        <p class="text-muted mb-0">Đã hủy</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="row mb-4">
                <!-- BIỂU ĐỒ DOANH THU -->
                <div class="col-lg-8 mb-4">
                    <div class="card">
                        <div class="card-header bg-light">
                            <h5 class="mb-0">
                                <i class="bi bi-graph-up"></i> Doanh thu 12 tháng gần nhất
                            </h5>
                        </div>
                        <div class="card-body">
                            <div class="chart-container">
                                <canvas id="revenueChart"></canvas>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- TOP SẢN PHẨM BÁN CHẠY -->
                <div class="col-lg-4 mb-4">
                    <div class="card">
                        <div class="card-header bg-light">
                            <h5 class="mb-0">
                                <i class="bi bi-star"></i> Top 5 sản phẩm bán chạy
                            </h5>
                        </div>
                        <div class="card-body p-0">
                            <div class="list-group list-group-flush">
                                <c:choose>
                                    <c:when test="${not empty topProducts}">
                                        <c:forEach var="item" items="${topProducts}" varStatus="status">
                                            <div class="list-group-item">
                                                <div class="d-flex align-items-center">
                                                    <div class="badge bg-primary rounded-circle me-3" style="width: 30px; height: 30px; display: flex; align-items: center; justify-content: center;">
                                                        ${status.index + 1}
                                                    </div>
                                                    <img src="/images/${item.product.hinhAnh}" 
                                                         class="product-img-small me-3" 
                                                         alt="${item.product.tenSanPham}"
                                                         onerror="this.src='https://via.placeholder.com/40x40? text=No+Image'">
                                                    <div class="flex-grow-1">
                                                        <h6 class="mb-0" style="font-size: 0.9rem;">
                                                            ${item. product.tenSanPham}
                                                        </h6>
                                                        <small class="text-muted">
                                                            Đã bán: <strong>${item.totalSold}</strong>
                                                        </small>
                                                    </div>
                                                </div>
                                            </div>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="list-group-item text-center text-muted py-4">
                                            <i class="bi bi-inbox fs-3 d-block mb-2"></i>
                                            Chưa có dữ liệu
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- ĐƠN HÀNG GẦN ĐÂY -->
            <div class="row">
                <div class="col-lg-12">
                    <div class="card">
                        <div class="card-header bg-light d-flex justify-content-between align-items-center">
                            <h5 class="mb-0">
                                <i class="bi bi-clock-history"></i> Đơn hàng gần đây
                            </h5>
                            <a href="/admin/orders" class="btn btn-sm btn-primary">
                                Xem tất cả <i class="bi bi-arrow-right"></i>
                            </a>
                        </div>
                        <div class="card-body p-0">
                            <div class="table-responsive">
                                <table class="table table-hover mb-0">
                                    <thead class="table-light">
                                        <tr>
                                            <th>Mã ĐH</th>
                                            <th>Khách hàng</th>
                                            <th>Ngày đặt</th>
                                            <th class="text-end">Tổng tiền</th>
                                            <th>Trạng thái</th>
                                            <th class="text-center">Thao tác</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:choose>
                                            <c:when test="${not empty recentOrders}">
                                                <c:forEach var="order" items="${recentOrders}">
                                                    <tr>
                                                        <td><strong>#${order.maDonHang}</strong></td>
                                                        <td>
                                                            <i class="bi bi-person-circle"></i>
                                                            ${order. nguoiDung.tenNguoiDung}
                                                        </td>
                                                        <td>
                                                            ${order.ngayDat.dayOfMonth}/${order.ngayDat.monthValue}/${order.ngayDat.year}
                                                        </td>
                                                        <td class="text-end">
                                                            <strong class="text-danger">
                                                                <fmt:formatNumber value="${order.tongTien}" type="number" groupingUsed="true"/>₫
                                                            </strong>
                                                        </td>
                                                        <td>
                                                            <c:choose>
                                                                <c:when test="${order. trangThai == 'Chờ xác nhận'}">
                                                                    <span class="status-badge bg-warning text-dark">
                                                                        <i class="bi bi-clock"></i> ${order.trangThai}
                                                                    </span>
                                                                </c:when>
                                                                <c:when test="${order.trangThai == 'Đang giao'}">
                                                                    <span class="status-badge bg-primary text-white">
                                                                        <i class="bi bi-truck"></i> ${order.trangThai}
                                                                    </span>
                                                                </c:when>
                                                                <c:when test="${order.trangThai == 'Hoàn thành'}">
                                                                    <span class="status-badge bg-success text-white">
                                                                        <i class="bi bi-check-circle"></i> ${order.trangThai}
                                                                    </span>
                                                                </c:when>
                                                                <c:otherwise>
                                                                    <span class="status-badge bg-danger text-white">
                                                                        <i class="bi bi-x-circle"></i> ${order.trangThai}
                                                                    </span>
                                                                </c:otherwise>
                                                            </c:choose>
                                                        </td>
                                                        <td class="text-center">
                                                            <a href="/admin/orders/${order.maDonHang}" 
                                                               class="btn btn-sm btn-outline-primary">
                                                                <i class="bi bi-eye"></i> Chi tiết
                                                            </a>
                                                        </td>
                                                    </tr>
                                                </c:forEach>
                                            </c:when>
                                            <c:otherwise>
                                                <tr>
                                                    <td colspan="6" class="text-center text-muted py-4">
                                                        <i class="bi bi-inbox fs-3 d-block mb-2"></i>
                                                        Chưa có đơn hàng nào
                                                    </td>
                                                </tr>
                                            </c:otherwise>
                                        </c:choose>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
// BIỂU ĐỒ DOANH THU
const ctx = document.getElementById('revenueChart');

const labels = [
    <c:forEach var="entry" items="${monthlyRevenue}" varStatus="status">
        '${entry.key}'${! status. last ? ',' : ''}
    </c:forEach>
];

const data = [
    <c:forEach var="entry" items="${monthlyRevenue}" varStatus="status">
        ${entry.value}${!status.last ? ',' : ''}
    </c:forEach>
];

new Chart(ctx, {
    type: 'bar',
    data: {
        labels: labels,
        datasets: [{
            label: 'Doanh thu (₫)',
            data: data,
            backgroundColor: 'rgba(54, 162, 235, 0.8)',
            borderColor: 'rgba(54, 162, 235, 1)',
            borderWidth: 1,
            borderRadius: 5
        }]
    },
    options: {
        responsive: true,
        maintainAspectRatio: false,
        plugins: {
            legend: {
                display: false
            },
            tooltip: {
                callbacks: {
                    label: function(context) {
                        let label = context.dataset.label || '';
                        if (label) {
                            label += ':  ';
                        }
                        label += new Intl.NumberFormat('vi-VN').format(context.parsed. y) + '₫';
                        return label;
                    }
                }
            }
        },
        scales: {
            y: {
                beginAtZero: true,
                ticks: {
                    callback: function(value) {
                        return new Intl.NumberFormat('vi-VN', {
                            notation: 'compact',
                            compactDisplay: 'short'
                        }).format(value) + '₫';
                    }
                }
            }
        }
    }
});
</script>
</body>
</html>