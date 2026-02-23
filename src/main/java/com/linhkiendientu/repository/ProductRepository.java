package com.linhkiendientu.repository;

import com.linhkiendientu.model.Category;
import com.linhkiendientu.model.Product;

import java.util.List;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface ProductRepository extends JpaRepository<Product, Integer> {
    
    // 1. Tìm kiếm theo tên (Có phân trang)
    // SQL Đếm:
	//		SELECT COUNT(MaSanPham) FROM SanPham WHERE TenSanPham LIKE N'%?%'
	//	SQL Lấy dữ liệu:
	//		SELECT * FROM SanPham 
	//		WHERE TenSanPham LIKE N'%?%' 
	//		ORDER BY MaSanPham ASC
	//		OFFSET ? ROWS FETCH NEXT ? ROWS ONLY
    Page<Product> findByTenSanPhamContaining(String tuKhoa, Pageable pageable);

    // 2. Lọc theo mã loại (Có phân trang)
    // 	SQL Đếm:
 	//		SELECT COUNT(MaSanPham) FROM SanPham WHERE MaLoaiSanPham = ?
 	//	SQL Lấy dữ liệu:
 	//		SELECT * FROM SanPham 
	//  	WHERE MaLoaiSanPham = ? 
	//  	ORDER BY MaSanPham ASC 
	//  	OFFSET ? ROWS FETCH NEXT ? ROWS ONLY
    Page<Product> findByLoaiSanPham_MaLoaiSanPham(Integer maLoai, Pageable pageable);
    
    // 3. Lấy sản phẩm liên quan (cùng loại, trừ sản phẩm hiện tại)
    // SQL:
    // 		SELECT TOP 4 * FROM SanPham 
    // 		WHERE MaLoaiSanPham = ? AND MaSanPham <> ?
    List<Product> findTop4ByLoaiSanPhamAndMaSanPhamNot(Category loaiSanPham, Integer maSanPham);

    // 4. Filter theo NSX
    // 	SQL Đếm:
 	//		SELECT COUNT(MaSanPham) FROM SanPham WHERE MaNSX = ?
 	//	SQL Lấy dữ liệu:
 	//		SELECT * FROM SanPham 
	//  	WHERE MaNSX = ? 
	//  	ORDER BY MaSanPham ASC 
	//  	OFFSET ? ROWS FETCH NEXT ? ROWS ONLY
    Page<Product> findByNhaSanXuat_MaNSX(Integer maNSX, Pageable pageable);
    
    // 5. Filter theo Loại + NSX
	// 	SQL Đếm:
	//    	SELECT COUNT(MaSanPham) FROM SanPham 
	//    	WHERE MaLoaiSanPham = ? AND MaNSX = ?
 	//	SQL Lấy dữ liệu:
 	//		SELECT * FROM SanPham 
	//    	WHERE MaLoaiSanPham = ? AND MaNSX = ? 
	//    	ORDER BY MaSanPham ASC 
	//    	OFFSET ? ROWS FETCH NEXT ? ROWS ONLY
    Page<Product> findByLoaiSanPham_MaLoaiSanPhamAndNhaSanXuat_MaNSX(
        Integer maLoai, 
        Integer maNSX, 
        Pageable pageable
    );
    
    // 6. Search + Filter Loại
    // 	SQL Đếm:
    //    	SELECT COUNT(MaSanPham) FROM SanPham WHERE TenSanPham LIKE N'%?%' AND MaLoaiSanPham = ?
    // SQL Lấy dữ liệu:
	//    SELECT * FROM SanPham 
	//    WHERE TenSanPham LIKE N'%?%' AND MaLoaiSanPham = ? 
	//    ORDER BY MaSanPham ASC 
	//    OFFSET ? ROWS FETCH NEXT ? ROWS ONLY
    Page<Product> findByTenSanPhamContainingAndLoaiSanPham_MaLoaiSanPham(
        String keyword, 
        Integer maLoai, 
        Pageable pageable
    );
    
    // 7. Search + Filter NSX
    // 	SQL Đếm:
    //    	SELECT COUNT(MaSanPham) FROM SanPham WHERE TenSanPham LIKE N'%?%' AND MaNSX = ?
    // SQL Lấy dữ liệu:
	//    SELECT * FROM SanPham 
	//    WHERE TenSanPham LIKE N'%?%' AND MaNSX = ? 
	//    ORDER BY MaSanPham ASC 
	//    OFFSET ? ROWS FETCH NEXT ? ROWS ONLY
    Page<Product> findByTenSanPhamContainingAndNhaSanXuat_MaNSX(
        String keyword, 
        Integer maNSX, 
        Pageable pageable
    );
    
    // 8. Search + Filter Loại + NSX
    // 	SQL Đếm:
	//		    SELECT COUNT(MaSanPham) FROM SanPham 
	//		    WHERE TenSanPham LIKE N'%?%' AND MaLoaiSanPham = ? AND MaNSX = ?
 	//	SQL Lấy dữ liệu:
	//		    SELECT * FROM SanPham 
	//		    WHERE TenSanPham LIKE N'%?%' AND MaLoaiSanPham = ? AND MaNSX = ? 
	//		    ORDER BY MaSanPham ASC 
	//		    OFFSET ? ROWS FETCH NEXT ? ROWS ONLY
    Page<Product> findByTenSanPhamContainingAndLoaiSanPham_MaLoaiSanPhamAndNhaSanXuat_MaNSX(
        String keyword, 
        Integer maLoai, 
        Integer maNSX, 
        Pageable pageable
    );
}