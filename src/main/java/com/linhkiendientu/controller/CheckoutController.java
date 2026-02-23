package com.linhkiendientu.controller;

import com. linhkiendientu. model.*;
import com.linhkiendientu.repository.OrderDetailRepository;
import com.linhkiendientu.repository. OrderRepository;
import com.linhkiendientu.repository.ProductRepository;
import com. linhkiendientu. service.CartService;
import com.linhkiendientu.service. QRCodeService;  // ✅ THÊM
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;

@Controller
@RequestMapping("/checkout")
public class CheckoutController {

    @Autowired
    private OrderRepository orderRepository;

    @Autowired
    private OrderDetailRepository orderDetailRepository;

    @Autowired
    private ProductRepository sanPhamRepository;

    @Autowired
    private CartService cartService;

    @Autowired
    private QRCodeService qrCodeService;  // ✅ THÊM

    // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    // HIỂN THỊ TRANG THANH TOÁN
    // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    @GetMapping
    public String showCheckout(HttpSession session, Model model) {
        System.out.println("╔═══════════════════════════════════════════╗");
        System.out. println("║           TRANG THANH TOÁN                ║");
        System.out.println("╚═══════════════════════════════════════════╝");

        // Kiểm tra đăng nhập
        User nguoiDung = (User) session.getAttribute("nguoiDung");
        if (nguoiDung == null) {
            System.out.println("❌ Chưa đăng nhập!");
            return "redirect:/auth/login?error=please_login";
        }

        // Lấy giỏ hàng
        @SuppressWarnings("unchecked")
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            System.out. println("❌ Giỏ hàng trống!");
            return "redirect:/cart";
        }

        // Tính tổng tiền
        Long tongTien = cartService.getTongTien(cart);

        System.out.println("👤 User: " + nguoiDung.getTenNguoiDung());
        System.out.println("📦 Số sản phẩm: " + cart.size());
        System.out.println("💰 Tổng tiền: " + tongTien);
        System.out.println("═══════════════════════════════════════════\n");

        model.addAttribute("nguoiDung", nguoiDung);
        model.addAttribute("cart", cart);
        model.addAttribute("tongTien", tongTien);

        return "checkout";
    }

    // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    // XỬ LÝ ĐẶT HÀNG (POST)
    // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    @PostMapping
    public String processCheckout(
            @RequestParam("diaChiGiaoHang") String diaChiGiaoHang,
            @RequestParam("soDienThoai") String soDienThoai,
            @RequestParam(value = "ghiChu", required = false, defaultValue = "") String ghiChu,
            @RequestParam(value = "paymentMethod", defaultValue = "COD") String paymentMethod,  // ✅ THÊM PARAMETER
            HttpSession session,
            RedirectAttributes redirectAttributes,
            Model model) {

        System.out.println("╔═══════════════════════════════════════════╗");
        System.out.println("║           XỬ LÝ ĐẶT HÀNG                  ║");
        System.out.println("╚═══════════════════════════════════════════╝");

        // Kiểm tra đăng nhập
        User nguoiDung = (User) session.getAttribute("nguoiDung");
        if (nguoiDung == null) {
            System. out.println("❌ Chưa đăng nhập!");
            redirectAttributes.addFlashAttribute("error", "Vui lòng đăng nhập!");
            return "redirect:/auth/login?error=please_login";
        }

        // Lấy giỏ hàng
        @SuppressWarnings("unchecked")
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            System.out.println("❌ Giỏ hàng trống!");
            redirectAttributes.addFlashAttribute("error", "Giỏ hàng trống!");
            return "redirect:/cart";
        }

        try {
            // Tạo đơn hàng
            Order order = new Order();
            order.setNguoiDung(nguoiDung);
            order. setTongTien(cartService.getTongTien(cart));
            order.setDiaChiGiaoHang(diaChiGiaoHang);
            order.setSoDienThoai(soDienThoai);
            order. setGhiChu(ghiChu);
            order. setPhuongThucThanhToan(paymentMethod);  // ✅ Lưu phương thức

            // ✅ Set trạng thái thanh toán (CHỈ 3 TRƯỜNG HỢP)
            switch (paymentMethod) {
                case "COD":
                    order.setTrangThaiThanhToan("Chưa thanh toán");
                    break;
                case "QRCODE":
                    order.setTrangThaiThanhToan("Chờ xác nhận thanh toán");
                    break;
                case "MOMO":
                    order.setTrangThaiThanhToan("Đang xử lý");
                    break;
                default:
                    order.setTrangThaiThanhToan("Chưa thanh toán");
            }

            // Lưu đơn hàng
            order = orderRepository.save(order);

            System.out.println("✅ Đã tạo đơn hàng:  #" + order.getMaDonHang());
            System.out.println("💳 Phương thức:  " + paymentMethod);
            System.out.println("📊 Trạng thái TT: " + order.getTrangThaiThanhToan());

            // Tạo chi tiết đơn hàng
            List<OrderDetail> orderDetailList = new ArrayList<>();
            for (CartItem item : cart) {
                Product sanPham = sanPhamRepository.findById(item.getMaSanPham()).orElse(null);
                if (sanPham != null) {
                    OrderDetail orderDetail = new OrderDetail();
                    orderDetail.setOrder(order);
                    orderDetail.setSanPham(sanPham);
                    orderDetail.setSoLuong(item.getSoLuong());
                    orderDetail.setDonGia(item.getDonGia());
                    orderDetailList.add(orderDetail);

                    System.out.println("   - " + sanPham.getTenSanPham() + " x " + item.getSoLuong());
                }
            }

            // Lưu chi tiết đơn hàng
            orderDetailRepository.saveAll(orderDetailList);

            System.out.println("✅ Đã lưu " + orderDetailList.size() + " chi tiết đơn hàng");
            System.out.println("💰 Tổng tiền: " + order.getTongTien());

            // Xóa giỏ hàng
            session.setAttribute("cart", cartService.clearCart());

            System.out.println("═══════════════════════════════════════════\n");

            // ✅ XỬ LÝ THEO PHƯƠNG THỨC (CHỈ 3 TRƯỜNG HỢP)
            switch (paymentMethod) {
                case "QRCODE":
                    // Chuyển đến trang QR Code
                    return "redirect:/checkout/qrcode?orderId=" + order.getMaDonHang();

                case "MOMO": 
                    // TODO: Tích hợp MoMo API
                    redirectAttributes.addFlashAttribute("info", "Tính năng MoMo đang phát triển!");
                    return "redirect:/checkout/success?orderId=" + order.getMaDonHang();

                case "COD":
                default:
                    // Redirect đến trang thành công
                    return "redirect:/checkout/success?orderId=" + order.getMaDonHang();
            }

        } catch (Exception e) {
            System. err.println("❌ Lỗi khi đặt hàng: " + e.getMessage());
            e.printStackTrace();
            model.addAttribute("error", "Có lỗi xảy ra khi đặt hàng. Vui lòng thử lại!");
            return "checkout";
        }
    }

    // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    // HIỂN THỊ TRANG QR CODE
    // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    @GetMapping("/qrcode")
    public String showQRCode(
            @RequestParam("orderId") Integer orderId,
            HttpSession session,
            Model model) {

        System.out.println("╔═══════════════════════════════════════════╗");
        System.out. println("║       HIỂN THỊ QR CODE THANH TOÁN         ║");
        System.out.println("╚═══════════════════════════════════════════╝");

        // Kiểm tra đăng nhập
        User nguoiDung = (User) session.getAttribute("nguoiDung");
        if (nguoiDung == null) {
            return "redirect:/auth/login?error=please_login";
        }

        // Lấy đơn hàng
        Order order = orderRepository.findById(orderId).orElse(null);

        if (order == null) {
            return "redirect:/cart";
        }

        // Tạo nội dung chuyển khoản
        String transferDescription = qrCodeService.generateTransferDescription(
            nguoiDung.getTenNguoiDung(),
            order.getMaDonHang()
        );

        // Tạo QR Code URL
        String qrCodeURL = qrCodeService.generateQRCodeURL(
            order.getTongTien(),
            transferDescription
        );

        // Lấy thông tin ngân hàng
        QRCodeService.BankInfo bankInfo = qrCodeService.getBankInfo();

        // Format ngày
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
        String ngayDatFormatted = order.getNgayDat().format(formatter);

        System.out.println("📦 Đơn hàng: #" + order.getMaDonHang());
        System.out. println("💰 Số tiền: " + order.getTongTien());
        System.out.println("📝 Nội dung:  " + transferDescription);
        System.out.println("🔗 QR URL: " + qrCodeURL);
        System.out.println("═══════════════════════════════════════════\n");

        // Gửi dữ liệu sang view
        model.addAttribute("nguoiDung", nguoiDung);
        model.addAttribute("order", order);
        model.addAttribute("qrCodeURL", qrCodeURL);
        model.addAttribute("bankInfo", bankInfo);
        model.addAttribute("transferDescription", transferDescription);
        model.addAttribute("ngayDatFormatted", ngayDatFormatted);

        return "qrcode-payment";
    }

    // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    // TRANG ĐẶT HÀNG THÀNH CÔNG
    // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    @GetMapping("/success")
    public String orderSuccess(
            @RequestParam("orderId") Integer orderId,
            HttpSession session,
            Model model) {

        System.out.println("╔═══════════════════════════════════════════╗");
        System.out.println("║         ĐẶT HÀNG THÀNH CÔNG               ║");
        System.out.println("╚═══════════════════════════════════════════╝");
        System.out.println("📦 Mã đơn hàng:  #" + orderId);

        // Lấy thông tin user
        User nguoiDung = (User) session.getAttribute("nguoiDung");
        model.addAttribute("nguoiDung", nguoiDung);

        // Lấy thông tin đơn hàng
        Order order = orderRepository. findById(orderId).orElse(null);

        if (order == null) {
            System.out.println("❌ Không tìm thấy đơn hàng!");
            return "redirect:/";
        }

        // ✅ Format ngày giờ
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
        String ngayDatFormatted = order.getNgayDat().format(formatter);

        System.out.println("✅ Tổng tiền: " + order. getTongTien());
        System.out.println("✅ Ngày đặt: " + ngayDatFormatted);
        System.out.println("═══════════════════════════════════════════\n");

        model.addAttribute("order", order);
        model.addAttribute("ngayDatFormatted", ngayDatFormatted);

        return "order-success";
    }
}