package com.linhkiendientu.model;

import jakarta.persistence.*;
import lombok.Data;

@Entity
@Table(name = "SanPham")
@Data
public class Product {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "MaSanPham")
    private Integer maSanPham;

    @Column(name = "TenSanPham", columnDefinition = "nvarchar(200)")
    private String tenSanPham;

    @Column(name = "DonGia")
    private Long donGia;

    @Column(name = "HinhAnh", columnDefinition = "nvarchar(MAX)")
    private String hinhAnh;

    @Column(name = "MoTa", columnDefinition = "nvarchar(MAX)")
    private String moTa;

    // Quan hệ: Nhiều sản phẩm thuộc 1 Nhà sản xuất
    @ManyToOne
    @JoinColumn(name = "MaNSX")
    private Manufacturer nhaSanXuat;

    // Quan hệ: Nhiều sản phẩm thuộc 1 Loại
    @ManyToOne
    @JoinColumn(name = "MaLoaiSanPham")
    private Category loaiSanPham;
}