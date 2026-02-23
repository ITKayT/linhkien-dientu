package com.linhkiendientu.controller;

import com.linhkiendientu.model.Admin;
import com.linhkiendientu.model.User;
import com.linhkiendientu.model.Order;
import com.linhkiendientu.repository.UserRepository;
import com.linhkiendientu.repository.OrderRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/admin/users")
public class AdminUserController {

    @Autowired
    private UserRepository nguoiDungRepository;
    
    @Autowired
    private OrderRepository orderRepository;

    // Kiểm tra admin
    private boolean checkAdmin(HttpSession session) {
        Admin admin = (Admin) session.getAttribute("admin");
        return admin != null;
    }

    // Danh sách người dùng
    @GetMapping
    public String listUsers(
            @RequestParam(value = "page", defaultValue = "0") int page,
            @RequestParam(value = "search", required = false) String search,
            @RequestParam(value = "status", required = false) String status,
            HttpSession session,
            Model model) {

        if (!checkAdmin(session)) {
            return "redirect:/admin/auth/login? error=please_login";
        }

        System.out.println("╔═══════════════════════════════════════════╗");
        System.out. println("║       ADMIN - DANH SÁCH NGƯỜI DÙNG        ║");
        System.out.println("╚═══════════════════════════════════════════╝");

        Admin admin = (Admin) session.getAttribute("admin");
        Pageable pageable = PageRequest. of(page, 10, Sort.by("maNguoiDung").descending());

        Page<User> users;
        
        if (search != null && ! search.isEmpty()) {
            users = nguoiDungRepository. findByTenNguoiDungContainingOrEmailContaining(
                search, search, pageable
            );
            System.out.println("🔍 Search:  " + search);
        } else if (status != null && !status.isEmpty()) {
            Boolean quyen = status.equals("active");
            users = nguoiDungRepository.findByQuyen(quyen, pageable);
            System.out.println("📌 Filter: " + (quyen ? "Hoạt động" : "Bị khóa"));
        } else {
            users = nguoiDungRepository.findAll(pageable);
        }

        // Thống kê
        long totalUsers = nguoiDungRepository.count();
        long activeUsers = nguoiDungRepository.countByQuyen(true);
        long lockedUsers = nguoiDungRepository.countByQuyen(false);

        System.out. println("👥 Tổng người dùng: " + totalUsers);
        System.out.println("✅ Hoạt động: " + activeUsers);
        System.out.println("❌ Bị khóa: " + lockedUsers);
        System.out.println("═══════════════════════════════════════════\n");

        model.addAttribute("admin", admin);
        model.addAttribute("users", users);
        model.addAttribute("currentSearch", search);
        model.addAttribute("currentStatus", status);
        model.addAttribute("currentPage", page);
        model.addAttribute("totalUsers", totalUsers);
        model.addAttribute("activeUsers", activeUsers);
        model.addAttribute("lockedUsers", lockedUsers);

        return "admin/users";
    }

    // Chi tiết người dùng
    @GetMapping("/{id}")
    public String userDetail(
            @PathVariable("id") Integer id,
            HttpSession session,
            Model model) {

        if (!checkAdmin(session)) {
            return "redirect:/admin/auth/login?error=please_login";
        }

        User user = nguoiDungRepository.findById(id).orElse(null);
        if (user == null) {
            return "redirect:/admin/users? error=not_found";
        }

        // Lấy danh sách đơn hàng của user
        List<Order> orders = orderRepository.findByNguoiDungOrderByNgayDatDesc(user);
        
        // Tính tổng chi tiêu
        long totalSpent = orders.stream()
            .mapToLong(Order::getTongTien)
            .sum();

        System.out.println("╔═══════════════════════════════════════════╗");
        System.out.println("║       ADMIN - CHI TIẾT NGƯỜI DÙNG         ║");
        System.out.println("╚═══════════════════════════════════════════╝");
        System.out.println("👤 User: " + user.getTenNguoiDung());
        System.out.println("📧 Email: " + user.getEmail());
        System.out.println("📦 Số đơn hàng:  " + orders.size());
        System.out.println("💰 Tổng chi tiêu: " + totalSpent);
        System.out.println("═══════════════════════════════════════════\n");

        Admin admin = (Admin) session.getAttribute("admin");
        model.addAttribute("admin", admin);
        model.addAttribute("user", user);
        model.addAttribute("orders", orders);
        model.addAttribute("totalOrders", orders.size());
        model.addAttribute("totalSpent", totalSpent);

        return "admin/user-detail";
    }

    // Khóa/Mở khóa tài khoản
    @PostMapping("/{id}/toggle-status")
    public String toggleStatus(
            @PathVariable("id") Integer id,
            HttpSession session) {

        if (!checkAdmin(session)) {
            return "redirect:/admin/auth/login? error=please_login";
        }

        System.out.println("╔═══════════════════════════════════════════╗");
        System.out. println("║       ADMIN - KHÓA/MỞ KHÓA TK            ║");
        System.out. println("╚═══════════════════════════════════════════╝");
        System.out.println("👤 User ID: " + id);

        try {
            User user = nguoiDungRepository.findById(id).orElse(null);
            if (user == null) {
                return "redirect:/admin/users? error=not_found";
            }

            // Toggle trạng thái
            user.setQuyen(!user.getQuyen());
            nguoiDungRepository.save(user);

            String status = user.getQuyen() ? "Mở khóa" : "Khóa";
            System. out.println("✅ " + status + " thành công!");
            System.out.println("═══════════════════════════════════════════\n");

            return "redirect:/admin/users/" + id + "?success=status_updated";

        } catch (Exception e) {
            System.err.println("❌ Lỗi: " + e.getMessage());
            return "redirect:/admin/users/" + id + "?error=update_failed";
        }
    }
}