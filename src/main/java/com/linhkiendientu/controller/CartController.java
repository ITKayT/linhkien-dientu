package com.linhkiendientu.controller;

import com.linhkiendientu.model.CartItem;
import com.linhkiendientu.model.User;
import com.linhkiendientu.model.Product;
import com.linhkiendientu.repository.ProductRepository;
import com.linhkiendientu.service.CartService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org. springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/cart")
public class CartController {

    @Autowired
    private ProductRepository sanPhamRepository;

    @Autowired
    private CartService cartService;

    // Hiển thị giỏ hàng
    @GetMapping
    public String viewCart(HttpSession session, Model model) {
        System.out.println("╔═══════════════════════════════════════════╗");
        System.out. println("║           XEM GIỎ HÀNG                    ║");
        System.out.println("╚═══════════════════════════════════════════╝");

        // Lấy giỏ hàng từ session
        @SuppressWarnings("unchecked")
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        // Lấy thông tin user
        User nguoiDung = (User) session.getAttribute("nguoiDung");
        model.addAttribute("nguoiDung", nguoiDung);

        // Tính tổng tiền
        Long tongTien = cartService.getTongTien(cart);
        Integer soLuongSanPham = cartService.getTotalQuantity(cart);

        System.out.println("📦 Số lượng sản phẩm:  " + soLuongSanPham);
        System.out.println("💰 Tổng tiền: " + tongTien);
        System.out.println("═══════════════════════════════════════════\n");

        model.addAttribute("cart", cart);
        model.addAttribute("tongTien", tongTien);
        model.addAttribute("soLuongSanPham", soLuongSanPham);

        return "cart";
    }

    // Thêm sản phẩm vào giỏ (từ trang chủ - GET)
    @GetMapping("/add")
    public String addToCartGet(@RequestParam("id") Integer maSanPham, HttpSession session) {
        return addToCartCommon(maSanPham, 1, session);
    }

    // Thêm sản phẩm vào giỏ (từ chi tiết - POST)
    @PostMapping("/add")
    public String addToCartPost(
            @RequestParam("maSanPham") Integer maSanPham,
            @RequestParam(value = "soLuong", defaultValue = "1") Integer soLuong,
            HttpSession session) {
        return addToCartCommon(maSanPham, soLuong, session);
    }

    // Logic chung cho thêm vào giỏ
    private String addToCartCommon(Integer maSanPham, Integer soLuong, HttpSession session) {
        System.out.println("╔═══════════════════════════════════════════╗");
        System.out.println("║         THÊM VÀO GIỎ HÀNG                 ║");
        System.out.println("╚═══════════════════════════════════════════╝");
        System.out.println("📦 Mã sản phẩm:  " + maSanPham);
        System.out.println("📊 Số lượng: " + soLuong);

        // Tìm sản phẩm
        Optional<Product> sanPhamOpt = sanPhamRepository.findById(maSanPham);

        if (sanPhamOpt.isEmpty()) {
            System.out. println("❌ Sản phẩm không tồn tại!");
            return "redirect:/";
        }

        Product sanPham = sanPhamOpt.get();
        System.out.println("✅ Sản phẩm:  " + sanPham.getTenSanPham());

        // Lấy giỏ hàng từ session
        @SuppressWarnings("unchecked")
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        // Thêm vào giỏ
        cart = cartService.addToCart(cart, sanPham, soLuong);

        // Lưu lại vào session
        session.setAttribute("cart", cart);

        System.out.println("═══════════════════════════════════════════\n");

        return "redirect:/cart";
    }

    // Xóa sản phẩm khỏi giỏ
    @GetMapping("/remove")
    public String removeFromCart(@RequestParam("id") Integer maSanPham, HttpSession session) {
        System.out.println("🗑️ Xóa sản phẩm:  " + maSanPham);

        @SuppressWarnings("unchecked")
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        cart = cartService.removeFromCart(cart, maSanPham);
        session.setAttribute("cart", cart);

        return "redirect:/cart";
    }

    // Cập nhật số lượng
    @PostMapping("/update")
    public String updateQuantity(
            @RequestParam("maSanPham") Integer maSanPham,
            @RequestParam("soLuong") Integer soLuong,
            HttpSession session) {

        System.out.println("🔄 Cập nhật - Mã:  " + maSanPham + ", Số lượng: " + soLuong);

        @SuppressWarnings("unchecked")
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        cart = cartService.updateQuantity(cart, maSanPham, soLuong);
        session.setAttribute("cart", cart);

        return "redirect:/cart";
    }

    // Xóa toàn bộ giỏ hàng
    @GetMapping("/clear")
    public String clearCart(HttpSession session) {
        System.out.println("🗑️ Xóa toàn bộ giỏ hàng");
        session.setAttribute("cart", cartService.clearCart());
        return "redirect:/cart";
    }
}