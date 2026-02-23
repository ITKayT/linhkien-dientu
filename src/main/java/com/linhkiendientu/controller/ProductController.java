package com.linhkiendientu.controller;

import com.linhkiendientu.model.User;
import com.linhkiendientu.model.Product;
import com.linhkiendientu.repository.ProductRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.Optional;

@Controller
@RequestMapping("/san-pham")
public class ProductController {

    @Autowired
    private ProductRepository sanPhamRepository;

    @GetMapping("/{id}")
    public String chiTietSanPham(
            @PathVariable("id") Integer maSanPham,
            HttpSession session,
            Model model) {
        
        System.out.println("╔═══════════════════════════════════════════╗");
        System.out. println("║         CHI TIẾT SẢN PHẨM                 ║");
        System.out.println("╚═══════════════════════════════════════════╝");
        System.out.println("📦 Mã sản phẩm:  " + maSanPham);
        
        // Lấy thông tin user (nếu có)
        User nguoiDung = (User) session.getAttribute("nguoiDung");
        model.addAttribute("nguoiDung", nguoiDung);
        
        // Tìm sản phẩm theo ID
        Optional<Product> sanPhamOpt = sanPhamRepository.findById(maSanPham);
        
        if (sanPhamOpt.isEmpty()) {
            System.out. println("❌ Không tìm thấy sản phẩm!");
            model.addAttribute("error", "Sản phẩm không tồn tại!");
            return "error";
        }
        
        Product sanPham = sanPhamOpt.get();
        System.out.println("✅ Tìm thấy:  " + sanPham.getTenSanPham());
        System.out.println("   Giá: " + sanPham.getDonGia());
        System.out.println("   Loại: " + (sanPham.getLoaiSanPham() != null ? sanPham.getLoaiSanPham().getTenLoaiSanPham() : "N/A"));
        System.out.println("   NSX: " + (sanPham.getNhaSanXuat() != null ? sanPham.getNhaSanXuat().getTenNSX() : "N/A"));
        System.out.println("═══════════════════════════════════════════\n");
        
        model.addAttribute("sanPham", sanPham);
        
        // Lấy sản phẩm liên quan (cùng loại)
        if (sanPham.getLoaiSanPham() != null) {
            var sanPhamLienQuan = sanPhamRepository
                .findTop4ByLoaiSanPhamAndMaSanPhamNot(
                    sanPham.getLoaiSanPham(), 
                    maSanPham
                );
            model.addAttribute("sanPhamLienQuan", sanPhamLienQuan);
        }
        
        return "product-detail";
    }
}