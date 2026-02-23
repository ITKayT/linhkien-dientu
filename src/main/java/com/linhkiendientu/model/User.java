package com.linhkiendientu.model;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "NguoiDung")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class User {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "MaNguoiDung")
    private Integer maNguoiDung;
    
    @Column(name = "TenNguoiDung", columnDefinition = "nvarchar(255)")
    private String tenNguoiDung;
    
    @Column(name = "Email", columnDefinition = "nvarchar(255)")
    private String email;
    
    @Column(name = "TenTaiKhoan", columnDefinition = "nvarchar(255)")
    private String tenTaiKhoan;
    
    @Column(name = "MatKhau", columnDefinition = "nvarchar(255)")
    private String matKhau;
    
    // true = Hoạt động, false = Bị khóa
    @Column(name = "Quyen")
    private Boolean quyen = true;
    
    @Column(name = "DiaChi", columnDefinition = "nvarchar(255)")
    private String diaChi;
    
    @Column(name = "SoDienThoai", columnDefinition = "nvarchar(255)")
    private String soDienThoai;

    public boolean isLocked() {
        return Boolean.FALSE.equals(quyen);
    }
    
    public boolean isActive() {
        return Boolean.TRUE.equals(quyen);
    }
}