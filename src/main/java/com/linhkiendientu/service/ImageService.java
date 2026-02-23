package com.linhkiendientu.service;

import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;

@Service
public class ImageService {

    private final Path storageFolder = Paths.get("D:\\JavaNangCao\\Images_KayTStore");

    // Khởi tạo:  Tạo thư mục nếu chưa có
    public ImageService() {
        try {
            Files.createDirectories(storageFolder);
        } catch (IOException e) {
            throw new RuntimeException("Không thể khởi tạo thư mục lưu ảnh", e);
        }
    }

    // ✅ Hàm lưu ảnh:  Giữ tên gốc + Clean + Timestamp
    public String saveImage(MultipartFile file) {
        if (file == null || file.isEmpty()) {
            return null;
        }

        try {
            // Lấy tên file gốc
            String originalFilename = file. getOriginalFilename();
            if (originalFilename == null || originalFilename.isEmpty()) {
                return null;
            }

            // Tách tên và extension
            String nameWithoutExt = originalFilename;
            String extension = "";
            
            int lastDotIndex = originalFilename.lastIndexOf(".");
            if (lastDotIndex > 0) {
                nameWithoutExt = originalFilename. substring(0, lastDotIndex);
                extension = originalFilename.substring(lastDotIndex); // Bao gồm dấu chấm
            }

            // ✅ Loại bỏ ký tự đặc biệt, chỉ giữ chữ, số, dấu gạch ngang
            nameWithoutExt = nameWithoutExt
                    .replaceAll("[^a-zA-Z0-9-_]", "-")  // Thay ký tự đặc biệt bằng dấu gạch ngang
                    .replaceAll("-+", "-")               // Loại bỏ dấu gạch ngang trùng
                    .replaceAll("^-|-$", "")             // Xóa dấu gạch ngang đầu/cuối
                    .toLowerCase();                      // Chuyển thành chữ thường

            // Nếu tên rỗng sau khi clean, dùng timestamp
            if (nameWithoutExt.isEmpty()) {
                nameWithoutExt = "image";
            }

            // Thêm timestamp để tránh trùng
            long timestamp = System.currentTimeMillis();
            String newFilename = nameWithoutExt + "_" + timestamp + extension;

            // Lưu file vào ổ cứng
            Path destination = this.storageFolder.resolve(newFilename);
            try (InputStream inputStream = file.getInputStream()) {
                Files.copy(inputStream, destination, StandardCopyOption.REPLACE_EXISTING);
            }

            System. out.println("💾 Đã lưu ảnh: " + newFilename);
            return newFilename;
            
        } catch (IOException e) {
            throw new RuntimeException("Lỗi khi lưu ảnh", e);
        }
    }

    // Hàm xóa ảnh
    public void deleteImage(String filename) {
        if (filename == null || filename.isEmpty()) {
            return;
        }
        
        try {
            Path file = this.storageFolder. resolve(filename);
            boolean deleted = Files.deleteIfExists(file);
            if (deleted) {
                System.out.println("🗑️ Đã xóa ảnh: " + filename);
            }
        } catch (IOException e) {
            System.err.println("❌ Lỗi khi xóa ảnh: " + e.getMessage());
        }
    }
}