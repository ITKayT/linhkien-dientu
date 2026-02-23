package com.linhkiendientu.controller;

import com.linhkiendientu.model.Admin;
import com.linhkiendientu.model.Order;
import com.linhkiendientu.repository.OrderRepository;
import jakarta.servlet.http.HttpSession;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/admin/orders")
public class AdminOrderController {

    @Autowired
    private OrderRepository orderRepository;

    // Kiểm tra admin
    private boolean checkAdmin(HttpSession session) {
        Admin admin = (Admin) session.getAttribute("admin");
        return admin != null;
    }

    @GetMapping
    public String listOrders(
            @RequestParam(value = "page", defaultValue = "0") int page,
            @RequestParam(value = "status", required = false) String status,
            HttpSession session,
            Model model) {

        if (! checkAdmin(session)) {
            return "redirect:/admin/auth/login? error=please_login";
        }

        System.out.println("╔═══════════════════════════════════════════╗");
        System.out.println("║       ADMIN - DANH SÁCH ĐƠN HÀNG          ║");
        System.out.println("╚═══════════════════════════════════════════╝");

        Admin admin = (Admin) session.getAttribute("admin");
        Pageable pageable = PageRequest. of(page, 10, Sort.by("ngayDat").descending());

        Page<Order> orders;
        
        if (status != null && ! status.isEmpty()) {
            System.out.println("📌 Filter status: [" + status + "]");
            System.out.println("📌 Status length: " + status.length());
            System.out.println("📌 Status bytes: " + java.util.Arrays.toString(status.getBytes(java.nio.charset.StandardCharsets.UTF_8)));
            
            orders = orderRepository.findByTrangThai(status, pageable);
            
            System.out.println("📦 Kết quả: " + orders.getTotalElements() + " đơn");
            
            // Debug từng đơn
            for (Order order : orders.getContent()) {
                System.out.println("   ✅ Đơn #" + order.getMaDonHang() + ": [" + order.getTrangThai() + "]");
            }
            
            // Nếu không có kết quả, kiểm tra tất cả
            if (orders. getTotalElements() == 0) {
                System.out.println("⚠️ Không tìm thấy!  Xem tất cả trạng thái trong DB:");
                List<Order> allOrders = orderRepository. findAll();
                for (Order o : allOrders) {
                    System.out.println("   - Đơn #" + o.getMaDonHang() + ": [" + o.getTrangThai() + "] " +
                                     "(equals?  " + o.getTrangThai().equals(status) + ")");
                }
            }
            
        } else {
            orders = orderRepository.findAll(pageable);
        }

        System.out.println("═══════════════════════════════════════════\n");

        model.addAttribute("admin", admin);
        model.addAttribute("orders", orders);
        model.addAttribute("currentStatus", status);
        model.addAttribute("currentPage", page);

        return "admin/orders";
    }

    // Chi tiết đơn hàng
    @GetMapping("/{id}")
    public String orderDetail(
            @PathVariable("id") Integer id,
            HttpSession session,
            Model model) {

        if (!checkAdmin(session)) {
            return "redirect:/admin/auth/login?error=please_login";
        }

        Order order = orderRepository. findById(id).orElse(null);
        if (order == null) {
            return "redirect:/admin/orders?error=not_found";
        }

        System.out.println("╔═══════════════════════════════════════════╗");
        System.out.println("║       ADMIN - CHI TIẾT ĐƠN HÀNG           ║");
        System.out.println("╚═══════════════════════════════════════════╝");
        System.out.println("📦 Mã đơn:  #" + id);
        System.out.println("👤 Khách:  " + order.getNguoiDung().getTenNguoiDung());
        System.out.println("💰 Tổng tiền:  " + order.getTongTien());
        System.out.println("📌 Trạng thái:  " + order.getTrangThai());
        System.out.println("═══════════════════════════════════════════\n");

        Admin admin = (Admin) session.getAttribute("admin");
        model.addAttribute("admin", admin);
        model.addAttribute("order", order);

        return "admin/order-detail";
    }
    
    @PostMapping("/{id}/confirm-payment")
    public String confirmPayment(
            @PathVariable("id") Integer id,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (!checkAdmin(session)) {
            return "redirect:/admin/auth/login?error=please_login";
        }

        System. out.println("╔═══════════════════════════════════════════╗");
        System.out.println("║      ADMIN XÁC NHẬN THANH TOÁN            ║");
        System.out.println("╚═══════════════════════════════════════════╝");

        try {
            Order order = orderRepository.findById(id).orElse(null);
            
            if (order == null) {
                redirectAttributes.addFlashAttribute("error", "Không tìm thấy đơn hàng!");
                return "redirect:/admin/orders";
            }

            Admin admin = (Admin) session.getAttribute("admin");
            
            System.out.println("📦 Đơn hàng:  #" + order.getMaDonHang());
            System.out.println("   Phương thức:  " + order.getPhuongThucThanhToan());
            System.out.println("   TT TT trước: " + order.getTrangThaiThanhToan());

            // Cập nhật trạng thái thanh toán
            order.setTrangThaiThanhToan("Đã thanh toán");

            // Nếu đơn còn "Chờ xác nhận" → Tự động chuyển "Đã xác nhận"
            if ("Chờ xác nhận".equals(order.getTrangThai())) {
                order. setTrangThai("Đã xác nhận");
                System.out.println("   ✅ Tự động:  Chờ xác nhận → Đã xác nhận");
            }

            orderRepository. save(order);

            System. out.println("   ✅ TT TT sau: " + order.getTrangThaiThanhToan());
            System.out.println("   👤 Admin: " + admin.getTenAdmin());
            System.out.println("═══════════════════════════════════════════\n");

            redirectAttributes.addFlashAttribute("success", "payment_confirmed");
            return "redirect:/admin/orders/" + id;

        } catch (Exception e) {
            System.err.println("❌ Lỗi: " + e.getMessage());
            e.printStackTrace();
            redirectAttributes. addFlashAttribute("error", "Có lỗi xảy ra!");
            return "redirect:/admin/orders/" + id;
        }
    }

    // Cập nhật trạng thái
    @PostMapping("/{id}/update-status")
    public String updateStatus(
            @PathVariable("id") Integer id,
            @RequestParam("trangThai") String trangThai,
            HttpSession session) {

        if (!checkAdmin(session)) {
            return "redirect:/admin/auth/login?error=please_login";
        }

        System.out.println("╔═══════════════════════════════════════════╗");
        System.out.println("║       ADMIN - CẬP NHẬT TRẠNG THÁI         ║");
        System.out.println("╚═══════════════════════════════════════════╝");
        System.out.println("📦 Đơn hàng: #" + id);
        System.out.println("📌 Trạng thái mới: " + trangThai);

        try {
            Order order = orderRepository.findById(id).orElse(null);
            if (order == null) {
                return "redirect:/admin/orders?error=not_found";
            }

            order.setTrangThai(trangThai);
            
            if ("Hoàn thành".equals(trangThai)) {
                order.setTrangThaiThanhToan("Đã thanh toán");
                System.out.println("✅ Tự động:  Đã thanh toán (Hoàn thành)");
            }
            
            orderRepository.save(order);

            System.out.println("✅ Cập nhật thành công!");
            System.out.println("═══════════════════════════════════════════\n");

            return "redirect:/admin/orders/" + id + "?success=updated";

        } catch (Exception e) {
            System.err.println("❌ Lỗi:  " + e.getMessage());
            return "redirect:/admin/orders/" + id + "?error=update_failed";
        }
    }
}