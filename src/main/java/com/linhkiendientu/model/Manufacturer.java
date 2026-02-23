package com.linhkiendientu.model;

import jakarta.persistence.*;
import lombok.Data;
import java.util.List;

@Entity
@Table(name = "NhaSanXuat")
@Data
public class Manufacturer {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "MaNSX")
    private Integer maNSX;

    @Column(name = "TenNSX", columnDefinition = "nvarchar(100)")
    private String tenNSX;

    @OneToMany(mappedBy = "nhaSanXuat")
    private List<Product> listSanPham;
}