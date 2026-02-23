package com.linhkiendientu.util;

import com.github.cage.Cage;
import com.github.cage.GCage;

import java.awt.image.BufferedImage;

public class CaptchaUtil {
    
    private static final Cage cage = new GCage();
    
    /**
     * Tạo mã CAPTCHA ngẫu nhiên
     * @return Chuỗi CAPTCHA (6 ký tự)
     */
    public static String generateCaptchaText() {
        // Tạo mã 6 ký tự (chữ và số)
        String chars = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"; // Bỏ I, O, 0, 1
        StringBuilder captcha = new StringBuilder();
        for (int i = 0; i < 6; i++) {
            int index = (int) (Math.random() * chars.length());
            captcha.append(chars.charAt(index));
        }
        return captcha.toString();
    }
    
    /**
     * Tạo hình ảnh CAPTCHA từ text
     * @param text Chuỗi CAPTCHA
     * @return BufferedImage
     */
    public static BufferedImage generateCaptchaImage(String text) {
        return cage.drawImage(text);
    }
}