package com.linhkiendientu.controller;

import com.linhkiendientu.model.User;
import com.linhkiendientu.model.Order;
import com.linhkiendientu.repository.OrderRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/orders")
public class OrderController {

    @Autowired
    private OrderRepository orderRepository;

    // Danh sách đơn hàng
    @GetMapping
    public String listOrders(HttpSession session, Model model) {
        System.out.println("╔═══════════════════════════════════════════╗");
        System.out. println("║         LỊCH SỬ ĐƠN HÀNG                  ║");
        System.out.println("╚═══════════════════════════════════════════╝");

        // Kiểm tra đăng nhập
        User nguoiDung = (User) session.getAttribute("nguoiDung");
        if (nguoiDung == null) {
            System.out. println("❌ Chưa đăng nhập!");
            return "redirect:/auth/login? error=please_login";
        }

        // Lấy danh sách đơn hàng của user
        List<Order> orders = orderRepository.findByNguoiDungOrderByNgayDatDesc(nguoiDung);

        System.out.println("👤 User:  " + nguoiDung. getTenNguoiDung());
        System.out.println("📦 Số đơn hàng: " + orders.size());
        
        if (! orders.isEmpty()) {
            System.out.println("\n=== DANH SÁCH ĐƠN HÀNG ===");
            for (Order order : orders) {
                System. out.println("  #" + order.getMaDonHang() + 
                                 " - " + order.getTrangThai() + 
                                 " - " + order.getTongTien() + "đ");
            }
        }
        System.out.println("═══════════════════════════════════════════\n");

        // Tạo DateTimeFormatter
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy HH: mm");
        
        // Tạo danh sách với ngày đã format
        List<Map<String, Object>> ordersData = new ArrayList<>();
        for (Order order : orders) {
            Map<String, Object> orderMap = new HashMap<>();
            orderMap.put("order", order);
            orderMap.put("ngayDatFormatted", order.getNgayDat().format(formatter));
            ordersData. add(orderMap);
        }

        model.addAttribute("nguoiDung", nguoiDung);
        model.addAttribute("orders", orders);
        model. addAttribute("ordersData", ordersData);

        return "orders";
    }

    // Chi tiết đơn hàng
    @GetMapping("/{id}")
    public String orderDetail(
            @PathVariable("id") Integer orderId,
            HttpSession session,
            Model model) {

        System.out.println("╔═══════════════════════════════════════════╗");
        System.out.println("║         CHI TIẾT ĐƠN HÀNG                 ║");
        System.out.println("╚═══════════════════════════════════════════╝");
        System.out.println("📦 Mã đơn hàng:  #" + orderId);

        // Kiểm tra đăng nhập
        User nguoiDung = (User) session.getAttribute("nguoiDung");
        if (nguoiDung == null) {
            System.out.println("❌ Chưa đăng nhập!");
            return "redirect:/auth/login?error=please_login";
        }

        // Lấy thông tin đơn hàng
        Order order = orderRepository.findById(orderId).orElse(null);

        if (order == null) {
            System.out.println("❌ Không tìm thấy đơn hàng!");
            return "redirect:/orders";
        }

        // Kiểm tra đơn hàng có phải của user không
        if (!order.getNguoiDung().getMaNguoiDung().equals(nguoiDung.getMaNguoiDung())) {
            System.out.println("❌ Đơn hàng không thuộc về user này!");
            return "redirect:/orders";
        }

        System. out.println("✅ Đơn hàng:  #" + order.getMaDonHang());
        System.out.println("   Trạng thái: " + order.getTrangThai());
        System.out.println("   Tổng tiền: " + order.getTongTien());
        System.out.println("   Số sản phẩm: " + (order.getOrderDetails() != null ? order.getOrderDetails().size() : 0));
        System.out.println("═══════════════════════════════════════════\n");

        // Format ngày giờ
        DateTimeFormatter formatter1 = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
        DateTimeFormatter formatter2 = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm: ss");
        
        String ngayDatFormatted1 = order.getNgayDat().format(formatter1);
        String ngayDatFormatted2 = order.getNgayDat().format(formatter2);

        model.addAttribute("nguoiDung", nguoiDung);
        model.addAttribute("order", order);
        model.addAttribute("ngayDatFormatted1", ngayDatFormatted1);
        model.addAttribute("ngayDatFormatted2", ngayDatFormatted2);

        return "order-detail";
    }
    
    @PostMapping("/{id}/cancel")
    public String cancelOrder(
            @PathVariable("id") Integer orderId,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        System.out.println("╔═══════════════════════════════════════════╗");
        System.out.println("║           USER HỦY ĐƠN HÀNG               ║");
        System.out.println("╚═══════════════════════════════════════════╝");

        // Kiểm tra đăng nhập
        User nguoiDung = (User) session.getAttribute("nguoiDung");
        if (nguoiDung == null) {
            return "redirect:/auth/login?error=please_login";
        }

        try {
            // Lấy đơn hàng
            Order order = orderRepository.findById(orderId).orElse(null);

            if (order == null) {
                redirectAttributes.addFlashAttribute("error", "Không tìm thấy đơn hàng!");
                return "redirect:/orders";
            }

            // Kiểm tra đơn hàng có phải của user không
            if (! order.getNguoiDung().getMaNguoiDung().equals(nguoiDung.getMaNguoiDung())) {
                System.out.println("❌ User không có quyền hủy đơn này!");
                redirectAttributes.addFlashAttribute("error", "Bạn không có quyền hủy đơn hàng này!");
                return "redirect:/orders";
            }

            System.out.println("📦 Đơn hàng:  #" + order.getMaDonHang());
            System.out.println("   Trạng thái hiện tại: " + order. getTrangThai());

            // Kiểm tra trạng thái (chỉ hủy được khi "Chờ xác nhận")
            if (!"Chờ xác nhận".equals(order.getTrangThai())) {
                System. out.println("❌ Không thể hủy đơn hàng ở trạng thái:  " + order.getTrangThai());
                redirectAttributes.addFlashAttribute("error", 
                    "Không thể hủy đơn hàng đã được xác nhận hoặc đang giao!");
                return "redirect:/orders/" + orderId;
            }

            // Cập nhật trạng thái
            order.setTrangThai("Đã hủy");
            orderRepository.save(order);

            System.out.println("✅ Đã hủy đơn hàng #" + orderId);
            System.out. println("   👤 User: " + nguoiDung.getTenNguoiDung());
            System. out.println("═══════════════════════════════════════════\n");

            redirectAttributes.addFlashAttribute("success", "Đã hủy đơn hàng #" + orderId + " thành công!");
            return "redirect:/orders";

        } catch (Exception e) {
            System.err.println("❌ Lỗi:  " + e.getMessage());
            e.printStackTrace();
            redirectAttributes. addFlashAttribute("error", "Có lỗi xảy ra khi hủy đơn hàng!");
            return "redirect:/orders";
        	}
    	}
	}