package com.linhkiendientu.model;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class CartItem {
    private Integer maSanPham;
    private String tenSanPham;
    private Long donGia;
    private String hinhAnh;
    private Integer soLuong;

    public Long getThanhTien() {
        if (donGia == null || soLuong == null) return 0L;
        return donGia * soLuong;
    }
}