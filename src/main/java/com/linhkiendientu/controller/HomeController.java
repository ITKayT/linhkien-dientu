package com.linhkiendientu.controller;

import com.linhkiendientu.model.User;
import com.linhkiendientu.model.Product;
import com.linhkiendientu.repository.CategoryRepository;
import com.linhkiendientu.repository.ProductRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org. springframework.web.bind.annotation.RequestParam;

@Controller
public class HomeController {

    @Autowired
    private ProductRepository sanPhamRepository;

    @Autowired
    private CategoryRepository loaiSanPhamRepository;

    @GetMapping("/")
    public String trangChu(
            Model model,
            HttpSession session,
            @RequestParam(name = "page", defaultValue = "0") int page,
            @RequestParam(name = "keyword", required = false) String keyword,
            @RequestParam(name = "cateId", required = false) Integer cateId
    ) {
        // Lấy thông tin người dùng đăng nhập
        User nguoiDung = (User) session.getAttribute("nguoiDung");
        model.addAttribute("nguoiDung", nguoiDung);
        
        // Cấu hình phân trang
        Pageable pageable = PageRequest.of(page, 6);
        Page<Product> pageResult;

        if (keyword != null && ! keyword.isEmpty()) {
            pageResult = sanPhamRepository.findByTenSanPhamContaining(keyword, pageable);
            model.addAttribute("keyword", keyword);
        } else if (cateId != null) {
            pageResult = sanPhamRepository.findByLoaiSanPham_MaLoaiSanPham(cateId, pageable);
            model.addAttribute("cateId", cateId);
        } else {
            pageResult = sanPhamRepository.findAll(pageable);
        }

        model.addAttribute("dsSanPham", pageResult);
        model.addAttribute("dsLoai", loaiSanPhamRepository.findAll());
        
        return "home";
    }
}