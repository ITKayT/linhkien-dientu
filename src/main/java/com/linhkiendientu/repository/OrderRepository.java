package com.linhkiendientu.repository;

import com.linhkiendientu.model.Order;
import com.linhkiendientu.model.User;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org. springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface OrderRepository extends JpaRepository<Order, Integer> {
    
    // Tìm đơn hàng theo user
	// SQL: SELECT MaDonHang, MaNguoiDung, NgayDat, TongTien, TrangThai, DiaChiGiaoHang, SoDienThoai, GhiChu, PhuongThucThanhToan, TrangThaiThanhToan
	//		FROM DonHang 
	//		WHERE MaNguoiDung = ? 
	//		ORDER BY NgayDat DESC
    List<Order> findByNguoiDungOrderByNgayDatDesc(User nguoiDung);
    
    // Tìm đơn hàng theo trạng thái (có phân trang)
    // SQL:
    // Tính toán số lượng trang:
    // SELECT COUNT(MaDonHang) FROM DonHang WHERE TrangThai = ?
    // SQL chính:
    // SELECT MaDonHang, MaNguoiDung, NgayDat, TongTien, TrangThai, DiaChiGiaoHang, SoDienThoai, GhiChu, PhuongThucThanhToan, TrangThaiThanhToan
	// FROM DonHang
	// WHERE TrangThai = ?
	// ORDER BY NgayDat DESC
	// OFFSET 0 ROWS
	// FETCH NEXT 10 ROWS ONLY
    Page<Order> findByTrangThai(String trangThai, Pageable pageable);
    
    // Lấy 5 đơn hàng mới nhất
    // SQ: SELECT TOP 5 
	//    	MaDonHang, DiaChiGiaoHang, GhiChu, NgayDat, PhuongThucThanhToan, SoDienThoai, TongTien, TrangThai, TrangThaiThanhToan, MaNguoiDung
	//	FROM 
	//    	DonHang
	// 	ORDER BY 
	//    	MaDonHang DESC
    List<Order> findTop5ByOrderByMaDonHangDesc();
}