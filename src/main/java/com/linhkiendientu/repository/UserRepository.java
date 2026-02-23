package com.linhkiendientu.repository;

import com.linhkiendientu.model.User;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface UserRepository extends JpaRepository<User, Integer> {
    
	// Tìm theo username
    // SQL: SELECT * FROM NguoiDung WHERE TenTaiKhoan = ?
    Optional<User> findByTenTaiKhoan(String tenTaiKhoan);
    
    // Tìm theo email
    // SQL: SELECT * FROM NguoiDung WHERE Email = ?
    Optional<User> findByEmail(String email);
    
    // Tìm theo username HOẶC email (Dùng cho chức năng login)
    // SQL: SELECT * FROM NguoiDung WHERE TenTaiKhoan = ? OR Email = ?
    Optional<User> findByTenTaiKhoanOrEmail(String tenTaiKhoan, String email);
    
    // Kiểm tra tồn tại username
    // SQL: SELECT TOP 1 1 FROM NguoiDung WHERE TenTaiKhoan = ?
    boolean existsByTenTaiKhoan(String tenTaiKhoan);
    
    // Kiểm tra tồn tại email
    // SQL: SELECT TOP 1 1 FROM NguoiDung WHERE Email = ?
    boolean existsByEmail(String email);
    
    // Tìm theo ID
    // SQL: SELECT * FROM NguoiDung WHERE MaNguoiDung = ?
    Optional<User> findByMaNguoiDung(Integer maNguoiDung);
    
    // Tìm kiếm theo tên hoặc email (có phân trang)
    // 	SQL Đếm:
    //    	SELECT COUNT(MaNguoiDung) FROM NguoiDung WHERE TenNguoiDung LIKE N'%?%' OR Email LIKE N'%?%'
    // SQL Lấy dữ liệu:
    //  SELECT * FROM NguoiDung 
    //    WHERE TenNguoiDung LIKE N'%?%' OR Email LIKE N'%?%'
    //    ORDER BY MaNguoiDung ASC 
    //    OFFSET ? ROWS FETCH NEXT ? ROWS ONLY
    Page<User> findByTenNguoiDungContainingOrEmailContaining(
        String tenNguoiDung, 
        String email, 
        Pageable pageable
    );
    
    // Tìm theo trạng thái (Hoạt động/Bị khóa)
    // 	SQL Đếm:
    //    	SELECT COUNT(MaNguoiDung) FROM NguoiDung WHERE Quyen = ?
    // SQL Lấy dữ liệu:
	///    SELECT * FROM NguoiDung 
    //    WHERE Quyen = ? 
    //    ORDER BY MaNguoiDung ASC 
    //    OFFSET ? ROWS FETCH NEXT ? ROWS ONLY
    Page<User> findByQuyen(Boolean quyen, Pageable pageable);
    
    // Đếm số người dùng theo trạng thái
    // SQL: SELECT COUNT(MaNguoiDung) FROM NguoiDung WHERE Quyen = ?
    long countByQuyen(Boolean quyen);
}