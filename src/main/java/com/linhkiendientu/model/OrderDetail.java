package com.linhkiendientu.model;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "ChiTietDonHang")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class OrderDetail {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "MaChiTiet")
    private Integer maChiTiet;
    
    @ManyToOne
    @JoinColumn(name = "MaDonHang")
    private Order order;
    
    @ManyToOne
    @JoinColumn(name = "MaSanPham")
    private Product sanPham;
    
    @Column(name = "SoLuong")
    private Integer soLuong;
    
    @Column(name = "DonGia")
    private Long donGia;
    
    // Hàm tính toán
    public Long getThanhTien() {
        if (donGia == null || soLuong == null) return 0L;
        return donGia * soLuong;
    }
}