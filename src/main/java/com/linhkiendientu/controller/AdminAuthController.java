package com.linhkiendientu.controller;

import com.linhkiendientu.model.Admin;
import com.linhkiendientu.repository.AdminRepository;
import com.linhkiendientu.util.EncryptUtil;

import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype. Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.Optional;

@Controller
@RequestMapping("/admin/auth")
public class AdminAuthController {

    @Autowired
    private AdminRepository adminRepository;

    // Trang đăng nhập admin
    @GetMapping("/login")
    public String showLoginForm() {
        return "admin/login";
    }

    // Xử lý đăng nhập admin
    @PostMapping("/login")
    public String processLogin(
            @RequestParam("username") String username,
            @RequestParam("password") String password,
            HttpSession session,
            Model model) {

        System.out.println("╔═══════════════════════════════════════════╗");
        System.out.println("║         ADMIN LOGIN                       ║");
        System.out.println("╚═══════════════════════════════════════════╝");
        System.out.println("👤 Username: " + username);

        // Mã hóa password
        String hashedPassword = EncryptUtil.encrypt(password);

        // Tìm admin
        Optional<Admin> adminOpt = adminRepository.findByUsername(username);

        if (adminOpt.isEmpty()) {
            System.out.println("❌ Username không tồn tại!");
            model.addAttribute("error", "Username hoặc password không đúng!");
            return "admin/login";
        }

        Admin admin = adminOpt.get();

        // Kiểm tra password
        if (!admin.getPassword().equals(hashedPassword)) {
            System.out.println("❌ Password sai!");
            model.addAttribute("error", "Username hoặc password không đúng!");
            return "admin/login";
        }

        // Kiểm tra quyền admin
        if (!admin.getQuyen()) {
            System.out.println("❌ Tài khoản bị khóa!");
            model.addAttribute("error", "Tài khoản admin đã bị khóa!");
            return "admin/login";
        }

        System.out.println("✅ Đăng nhập thành công!");
        System.out.println("═══════════════════════════════════════════\n");

        // Lưu admin vào session
        session.setAttribute("admin", admin);

        return "redirect:/admin";
    }

    // Đăng xuất admin
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        System.out.println("🚪 Admin đăng xuất");
        session.removeAttribute("admin");
        return "redirect:/admin/auth/login? logout";
    }
}