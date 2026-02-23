package com.linhkiendientu.model;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;

@Entity
@Table(name = "DonHang")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Order {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "MaDonHang")
    private Integer maDonHang;
    
    @ManyToOne
    @JoinColumn(name = "MaNguoiDung")
    private User nguoiDung;
    
    @Column(name = "NgayDat")
    private LocalDateTime ngayDat = LocalDateTime.now();
    
    @Column(name = "TongTien")
    private Long tongTien;
    
    @Column(name = "TrangThai", columnDefinition = "nvarchar(50)")
    private String trangThai = "Chờ xác nhận";
    
    @Column(name = "DiaChiGiaoHang", columnDefinition = "nvarchar(500)")
    private String diaChiGiaoHang;
    
    @Column(name = "SoDienThoai", columnDefinition = "varchar(20)")
    private String soDienThoai;
    
    @Column(name = "GhiChu", columnDefinition = "nvarchar(500)")
    private String ghiChu;
    
    @Column(name = "PhuongThucThanhToan", columnDefinition = "nvarchar(50)")
    private String phuongThucThanhToan = "COD";

    @Column(name = "TrangThaiThanhToan", columnDefinition = "nvarchar(50)")
    private String trangThaiThanhToan = "Chưa thanh toán";
    
    @OneToMany(mappedBy = "order", cascade = CascadeType.ALL)
    private List<OrderDetail> orderDetails;
    
    @PrePersist
    @PreUpdate
    public void trimFields() {
        if (this.trangThai != null) this.trangThai = this.trangThai.trim();
        if (this.diaChiGiaoHang != null) this.diaChiGiaoHang = this.diaChiGiaoHang.trim();
        if (this.ghiChu != null) this.ghiChu = this.ghiChu.trim();
    }
    
    public String getFormattedNgayDat() {
        if (ngayDat == null) return "";
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
        return ngayDat.format(formatter);
    }
}