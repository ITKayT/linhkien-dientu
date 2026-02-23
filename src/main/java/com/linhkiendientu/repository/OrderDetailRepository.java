package com.linhkiendientu.repository;

import com.linhkiendientu.model.OrderDetail;

import java.util.List;

import org. springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

@Repository
public interface OrderDetailRepository extends JpaRepository<OrderDetail, Integer> {
	// Tìm chi tiết đơn hàng theo mã đơn hàng
	// SQL: SELECT MaChiTiet, DonGia, SoLuong, MaDonHang, MaSanPham
	//		FROM ChiTietDonHang
	//		WHERE MaDonHang = ?
    List<OrderDetail> findByOrder_MaDonHang(Integer maDonHang);
    
    // Top sản phẩm bán chạy
    @Query("SELECT sanPham, SUM(soLuong) as totalSold " +
            "FROM OrderDetail " +
            "JOIN order " + 
            "WHERE trangThai IN ('Hoàn thành', 'Đang giao') " +
            "GROUP BY sanPham " +
            "ORDER BY totalSold DESC")
     List<Object[]> findTopSellingProducts();
}