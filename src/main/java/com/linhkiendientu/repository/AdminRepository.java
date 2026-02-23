package com.linhkiendientu.repository;

import com.linhkiendientu.model.Admin;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface AdminRepository extends JpaRepository<Admin, Integer> {
    
    // Tìm admin theo username
	// SQL: SELECT MaAdmin, TenAdmin, Username, Password, Quyen 
	// 		FROM ADMIN 
	//		WHERE Username = ?
    Optional<Admin> findByUsername(String username);
    // Optional là hộp có thể rỗng để tìm duy nhất 1 kết quả
    
    // Kiểm tra username tồn tại
    // SQL: SELECT TOP 1 1 FROM Admin WHERE Username = ?
    // Top 1 để đảm bảo khi tìm thấy Username thì sẽ dừng lệnh ngay lập tức
    boolean existsByUsername(String username);
}