package com.linhkiendientu.controller;

import com.linhkiendientu.model.Admin;
import com.linhkiendientu.model.Order;
import com.linhkiendientu.repository.*;
import jakarta.servlet.http.HttpSession;

import java.time.LocalDate;
import java.time.YearMonth;
import java.util.*;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org. springframework.web.bind.annotation. RequestMapping;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private ProductRepository productRepository;

    @Autowired
    private OrderRepository orderRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private OrderDetailRepository orderDetailRepository;

    // Kiểm tra admin
    private boolean checkAdmin(HttpSession session) {
        Admin admin = (Admin) session.getAttribute("admin");
        return admin != null;
    }

    @GetMapping
    public String dashboard(HttpSession session, Model model) {
        if (!checkAdmin(session)) {
            return "redirect:/admin/auth/login?error=please_login";
        }

        System.out.println("╔═══════════════════════════════════════════╗");
        System.out. println("║           ADMIN - DASHBOARD               ║");
        System.out.println("╚═══════════════════════════════════════════╝");

        Admin admin = (Admin) session.getAttribute("admin");

        // THỐNG KÊ TỔNG QUAN
        long totalProducts = productRepository.count();
        long totalOrders = orderRepository.count();
        long totalUsers = userRepository.count();
        
        // Tính tổng doanh thu
        List<Order> allOrders = orderRepository.findAll();
        long totalRevenue = allOrders.stream()
                .filter(order -> order.getTrangThai() != null && 
                               (order.getTrangThai().equals("Hoàn thành") || 
                                order.getTrangThai().equals("Đang giao")))
                .mapToLong(Order::getTongTien)
                .sum();

        System.out.println("📊 Tổng sản phẩm: " + totalProducts);
        System.out.println("📦 Tổng đơn hàng: " + totalOrders);
        System.out. println("👥 Tổng người dùng: " + totalUsers);
        System.out.println("💰 Tổng doanh thu: " + totalRevenue);

        // THỐNG KÊ THEO TRẠNG THÁI ĐƠN HÀNG
        long pendingOrders = allOrders.stream()
                .filter(o -> "Chờ xác nhận".equals(o.getTrangThai()))
                .count();
        long shippingOrders = allOrders. stream()
                .filter(o -> "Đang giao". equals(o. getTrangThai()))
                .count();
        long completedOrders = allOrders.stream()
                .filter(o -> "Hoàn thành".equals(o.getTrangThai()))
                .count();
        long cancelledOrders = allOrders.stream()
                .filter(o -> "Đã hủy".equals(o.getTrangThai()))
                .count();

        // DOANH THU 12 THÁNG GẦN NHẤT
        Map<String, Long> monthlyRevenue = calculateMonthlyRevenue(allOrders);

        // TOP 5 SẢN PHẨM BÁN CHẠY
        List<Map<String, Object>> topProducts = getTopProducts();

        // ĐƠN HÀNG GẦN NHẤT
        List<Order> recentOrders = orderRepository.findTop5ByOrderByMaDonHangDesc();

        System.out.println("═══════════════════════════════════════════\n");

        // Gửi dữ liệu cho view
        model.addAttribute("admin", admin);
        model.addAttribute("totalProducts", totalProducts);
        model.addAttribute("totalOrders", totalOrders);
        model.addAttribute("totalUsers", totalUsers);
        model.addAttribute("totalRevenue", totalRevenue);
        model.addAttribute("pendingOrders", pendingOrders);
        model.addAttribute("shippingOrders", shippingOrders);
        model.addAttribute("completedOrders", completedOrders);
        model.addAttribute("cancelledOrders", cancelledOrders);
        model.addAttribute("monthlyRevenue", monthlyRevenue);
        model.addAttribute("topProducts", topProducts);
        model.addAttribute("recentOrders", recentOrders);

        return "admin/dashboard";
    }

    // Tính doanh thu 12 tháng
    private Map<String, Long> calculateMonthlyRevenue(List<Order> orders) {
        Map<String, Long> revenue = new LinkedHashMap<>();
        
        // Lấy 12 tháng gần nhất
        YearMonth currentMonth = YearMonth.now();
        for (int i = 11; i >= 0; i--) {
            YearMonth month = currentMonth.minusMonths(i);
            String key = month.getMonth().getValue() + "/" + month.getYear();
            revenue.put(key, 0L);
        }

        // Tính doanh thu theo tháng
        for (Order order : orders) {
            if (order.getNgayDat() != null && 
                ("Hoàn thành".equals(order.getTrangThai()) || 
                 "Đang giao".equals(order.getTrangThai()))) {
                
                LocalDate orderDate = order.getNgayDat().toLocalDate();
                String key = orderDate.getMonthValue() + "/" + orderDate.getYear();
                
                if (revenue.containsKey(key)) {
                    revenue.put(key, revenue.get(key) + order.getTongTien());
                }
            }
        }

        return revenue;
    }

    // Top 5 sản phẩm bán chạy
    private List<Map<String, Object>> getTopProducts() {
        List<Object[]> results = orderDetailRepository.findTopSellingProducts();
        
        List<Map<String, Object>> topProducts = new ArrayList<>();
        int count = 0;
        for (Object[] row : results) {
            if (count >= 5) break;
            
            Map<String, Object> product = new HashMap<>();
            product.put("product", row[0]);
            product.put("totalSold", row[1]);
            topProducts. add(product);
            count++;
        }
        
        return topProducts;
    }
}