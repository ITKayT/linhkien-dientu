package com.linhkiendientu.service;

import com.linhkiendientu.model.CartItem;
import com.linhkiendientu.model.Product;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
public class CartService {

    // Thêm sản phẩm vào giỏ
    public List<CartItem> addToCart(List<CartItem> cart, Product sanPham, Integer soLuong) {
        if (cart == null) {
            cart = new ArrayList<>();
        }

        // Kiểm tra sản phẩm đã có trong giỏ chưa
        boolean found = false;
        for (CartItem item : cart) {
            if (item.getMaSanPham().equals(sanPham.getMaSanPham())) {
                // Đã có → Tăng số lượng
                item.setSoLuong(item.getSoLuong() + soLuong);
                found = true;
                System.out.println("✅ Cập nhật số lượng:  " + sanPham.getTenSanPham() + " → " + item.getSoLuong());
                break;
            }
        }

        // Chưa có → Thêm mới
        if (!found) {
            CartItem newItem = new CartItem(
                sanPham.getMaSanPham(),
                sanPham.getTenSanPham(),
                sanPham.getDonGia(),
                sanPham.getHinhAnh(),
                soLuong
            );
            cart.add(newItem);
            System.out.println("✅ Thêm mới: " + sanPham.getTenSanPham() + " x " + soLuong);
        }

        return cart;
    }

    // Xóa sản phẩm khỏi giỏ
    public List<CartItem> removeFromCart(List<CartItem> cart, Integer maSanPham) {
        if (cart != null) {
            cart.removeIf(item -> item.getMaSanPham().equals(maSanPham));
            System.out.println("🗑️ Đã xóa sản phẩm: " + maSanPham);
        }
        return cart;
    }

    // Cập nhật số lượng
    public List<CartItem> updateQuantity(List<CartItem> cart, Integer maSanPham, Integer soLuong) {
        if (cart != null) {
            for (CartItem item : cart) {
                if (item.getMaSanPham().equals(maSanPham)) {
                    if (soLuong <= 0) {
                        // Số lượng <= 0 → Xóa
                        return removeFromCart(cart, maSanPham);
                    } else {
                        item.setSoLuong(soLuong);
                        System.out.println("🔄 Cập nhật số lượng: " + item.getTenSanPham() + " → " + soLuong);
                    }
                    break;
                }
            }
        }
        return cart;
    }

    // Tính tổng tiền
    public Long getTongTien(List<CartItem> cart) {
        if (cart == null || cart.isEmpty()) {
            return 0L;
        }
        return cart.stream()
                   .mapToLong(CartItem::getThanhTien)
                   .sum();
    }

    // Đếm số lượng item trong giỏ
    public Integer countItems(List<CartItem> cart) {
        if (cart == null || cart.isEmpty()) {
            return 0;
        }
        return cart.size();
    }

    // Tính tổng số sản phẩm (bao gồm số lượng)
    public Integer getTotalQuantity(List<CartItem> cart) {
        if (cart == null || cart.isEmpty()) {
            return 0;
        }
        return cart.stream()
                   .mapToInt(CartItem::getSoLuong)
                   .sum();
    }

    // Xóa toàn bộ giỏ hàng
    public List<CartItem> clearCart() {
        System.out.println("🗑️ Xóa toàn bộ giỏ hàng");
        return new ArrayList<>();
    }
}