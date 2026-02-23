package com.linhkiendientu. controller;

import com.linhkiendientu.model.User;
import com.linhkiendientu.service.UserService;
import com.linhkiendientu.util.CaptchaUtil;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.imageio.ImageIO;
import java.awt.image.BufferedImage;
import java.io.IOException;
import java.util.Optional;

@Controller
@RequestMapping("/auth")
public class AuthController {
    
    @Autowired
    private UserService nguoiDungService;
    
    private static final int MAX_LOGIN_ATTEMPTS = 3;
    
    // =============== ĐĂNG NHẬP ===============
    
    @GetMapping("login")
    public String showLoginForm(HttpSession session, Model model) {
        Integer loginAttempts = (Integer) session.getAttribute("loginAttempts");
        if (loginAttempts == null) {
            loginAttempts = 0;
        }
        
        // Yêu cầu CAPTCHA nếu đăng nhập sai >= 3 lần
        if (loginAttempts >= MAX_LOGIN_ATTEMPTS) {
            model.addAttribute("requireCaptcha", true);
        }
        
        return "login";
    }
    
    @PostMapping("/login")
    public String login(
            @RequestParam("username") String username,
            @RequestParam("password") String password,
            @RequestParam(value = "captcha", required = false) String captchaAnswer,
            HttpSession session,
            Model model) {
        
        // Khởi tạo số lần đăng nhập sai
        Integer loginAttempts = (Integer) session.getAttribute("loginAttempts");
        if (loginAttempts == null) {
            loginAttempts = 0;
        }
        
        System.out.println("╔═══════════════════════════════════════════╗");
        System.out. println("║              ĐĂNG NHẬP                    ║");
        System.out.println("╚═══════════════════════════════════════════╝");
        System.out.println("Username: " + username);
        System.out.println("Login attempts: " + loginAttempts);
        
        // Kiểm tra CAPTCHA nếu đã sai >= 3 lần
        if (loginAttempts >= MAX_LOGIN_ATTEMPTS) {
            String captchaCode = (String) session.getAttribute("captchaCode");
            
            if (captchaCode == null) {
                model.addAttribute("error", "Vui lòng nhập mã xác nhận!");
                model.addAttribute("requireCaptcha", true);
                return "login";
            }
            
            if (captchaAnswer == null || captchaAnswer.trim().isEmpty()) {
                model. addAttribute("error", "Vui lòng nhập mã xác nhận!");
                model.addAttribute("requireCaptcha", true);
                return "login";
            }
            
            // So sánh CAPTCHA (KHÔNG phân biệt hoa thường)
            if (!captchaAnswer.equalsIgnoreCase(captchaCode)) {
                System.out.println("❌ CAPTCHA SAI");
                System.out.println("   Expected: " + captchaCode);
                System.out.println("   Got: " + captchaAnswer);
                model.addAttribute("error", "Mã xác nhận không đúng!");
                model.addAttribute("requireCaptcha", true);
                return "login";
            }
            
            System.out.println("✅ CAPTCHA ĐÚNG");
        }
        
        // Đăng nhập
        User nguoiDung = nguoiDungService.dangNhap(username, password);
        
        if (nguoiDung != null) {
            // Đăng nhập thành công
            session.setAttribute("loginAttempts", 0);
            session.removeAttribute("captchaCode");
            session.setAttribute("nguoiDung", nguoiDung);
            session.setAttribute("username", username);
            
            System.out.println("✅ ĐĂNG NHẬP THÀNH CÔNG");
            System.out.println("═══════════════════════════════════════════\n");
            
            return "redirect:/";
        } else {
            // Đăng nhập thất bại
            loginAttempts++;
            session.setAttribute("loginAttempts", loginAttempts);
            
            System.out.println("❌ ĐĂNG NHẬP SAI - Lần thử:  " + loginAttempts);
            
            Optional<User> userCheck = nguoiDungService. layThongTin(username);
            if (userCheck.isPresent() && ! userCheck.get().getQuyen()) {
                model.addAttribute("error", "Tài khoản của bạn đã bị khóa!  Vui lòng liên hệ quản trị viên.");
            } else {
                model.addAttribute("error", "Tài khoản hoặc mật khẩu sai!");
            }
            
            if (loginAttempts >= MAX_LOGIN_ATTEMPTS) {
                model.addAttribute("requireCaptcha", true);
            }
            
            System.out.println("═══════════════════════════════════════════\n");
            return "login";
        }
    }
    
    // =============== CAPTCHA IMAGE ===============
    
    @GetMapping("/captcha")
    public void getCaptcha(HttpSession session, HttpServletResponse response) throws IOException {
        // Tạo mã CAPTCHA ngẫu nhiên
        String captchaCode = CaptchaUtil.generateCaptchaText();
        session.setAttribute("captchaCode", captchaCode);
        
        System.out.println("🔒 Generated CAPTCHA: " + captchaCode);
        
        // Tạo hình ảnh
        BufferedImage captchaImage = CaptchaUtil.generateCaptchaImage(captchaCode);
        
        // Trả về hình ảnh PNG
        response.setContentType("image/png");
        response.setHeader("Cache-Control", "no-store, no-cache, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);
        
        ImageIO.write(captchaImage, "png", response.getOutputStream());
    }
    
    // =============== ĐĂNG KÝ ===============
    
    @GetMapping("/register")
    public String showRegisterForm() {
        return "register";
    }
    
    @PostMapping("/register")
    public String register(
            @RequestParam("hoten") String hoTen,
            @RequestParam("username") String tenDangNhap,
            @RequestParam("email") String email,
            @RequestParam(value = "sdt", required = false) String soDienThoai,
            @RequestParam(value = "diachi", required = false) String diaChi,
            @RequestParam("password") String matKhau,
            @RequestParam("confirmPassword") String xacNhanMatKhau,
            Model model) {
        
        System.out.println("╔═══════════════════════════════════════════╗");
        System.out.println("║         ĐĂNG KÝ TÀI KHOẢN                 ║");
        System.out.println("╚═══════════════════════════════════════════╝");
        System.out.println("Username: " + tenDangNhap);
        System.out. println("Email: " + email);
        
        String error = nguoiDungService.dangKy(hoTen, tenDangNhap, email, 
                                               soDienThoai, diaChi, matKhau, xacNhanMatKhau);
        
        if (error != null) {
            System.out.println("❌ Đăng ký thất bại: " + error);
            model.addAttribute("error", error);
            return "register";
        }
        
        System. out.println("✅ Đăng ký thành công!");
        System.out.println("═══════════════════════════════════════════\n");
        
        return "redirect:/auth/login?success=1";
    }
    
    // =============== ĐĂNG XUẤT ===============

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        try {
            // Lấy thông tin user trước khi xóa (để log)
            String username = (String) session.getAttribute("username");
            
            if (username != null) {
                System.out.println("╔═══════════════════════════════════════════╗");
                System.out.println("║              ĐĂNG XUẤT                    ║");
                System.out.println("╚═══════════════════════════════════════════╝");
                System.out.println("👤 User: " + username);
                System.out.println("🚪 Đăng xuất thành công!");
                System.out.println("═══════════════════════════════════════════\n");
            }
            
            // Xóa toàn bộ session
            session.invalidate();
            
        } catch (Exception e) {
            System.err.println("❌ Lỗi khi đăng xuất: " + e.getMessage());
        }
        
        return "redirect:/auth/login?logout=success";
    }
}