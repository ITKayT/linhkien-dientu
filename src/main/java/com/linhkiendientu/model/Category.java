package com.linhkiendientu.model;

import jakarta.persistence.*;
import lombok.Data;
import java.util.List;

@Entity
@Table(name = "LoaiSanPham")
@Data
public class Category {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "MaLoaiSanPham")
    private Integer maLoaiSanPham;

    @Column(name = "TenLoaiSanPham", columnDefinition = "nvarchar(100)")
    private String tenLoaiSanPham;

    @OneToMany(mappedBy = "loaiSanPham")
    private List<Product> listSanPham;
}