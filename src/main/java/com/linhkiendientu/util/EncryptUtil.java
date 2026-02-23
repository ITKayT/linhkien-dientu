package com.linhkiendientu.util;

import org.apache.commons.codec.digest.DigestUtils;

public class EncryptUtil {
    
    /**
     * Mã hóa password bằng MD5
     * @param plainText Mật khẩu gốc
     * @return Chuỗi MD5 đã mã hóa
     */
    public static String encrypt(String plainText) {
        if (plainText == null || plainText.isEmpty()) {
            return null;
        }
        return DigestUtils.md5Hex(plainText);
    }
    
    /**
     * Kiểm tra password có khớp với hash không
     * @param plainText Mật khẩu gốc
     * @param hashedText MD5 hash trong database
     * @return true nếu khớp
     */
    public static boolean verify(String plainText, String hashedText) {
        if (plainText == null || hashedText == null) {
            return false;
        }
        
        // Nếu password trong DB là plain text (tài khoản cũ)
        if (hashedText.length() != 32) {
            return plainText.equals(hashedText);
        }
        
        // So sánh MD5 hash
        String hashedInput = encrypt(plainText);
        return hashedText.equals(hashedInput);
    }
}