package com.linhkiendientu.service;

import com.linhkiendientu.model.User;
import com.linhkiendientu.repository.UserRepository;
import com.linhkiendientu.util.EncryptUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Optional;

@Service
public class UserService {
    
    @Autowired
    private UserRepository nguoiDungRepository;
    
    //Đăng ký tài khoản mới
    public String dangKy(String tenNguoiDung, String tenTaiKhoan, String email, 
                         String soDienThoai, String diaChi, String matKhau, String xacNhanMatKhau) {
        
        // Validate
        if (tenNguoiDung == null || tenTaiKhoan == null || email == null || matKhau == null) {
            return "Vui lòng điền đầy đủ thông tin bắt buộc!";
        }
        
        if (! matKhau.equals(xacNhanMatKhau)) {
            return "Mật khẩu xác nhận không khớp!";
        }
        
        if (matKhau.length() < 6) {
            return "Mật khẩu phải có ít nhất 6 ký tự!";
        }
        
        // Kiểm tra tồn tại
        if (nguoiDungRepository.existsByTenTaiKhoan(tenTaiKhoan)) {
            return "Tên đăng nhập đã tồn tại!";
        }
        
        if (nguoiDungRepository.existsByEmail(email)) {
            return "Email đã được sử dụng!";
        }
        
        // Mã hóa password
        String hashedPassword = EncryptUtil.encrypt(matKhau);
        
        if (hashedPassword == null) {
            return "Lỗi mã hóa mật khẩu!";
        }
        
        // Tạo user mới bằng setter
        User nguoiDung = new User();
        nguoiDung.setTenNguoiDung(tenNguoiDung);
        nguoiDung.setTenTaiKhoan(tenTaiKhoan);
        nguoiDung.setEmail(email);
        nguoiDung.setMatKhau(hashedPassword);
        nguoiDung.setSoDienThoai(soDienThoai);
        nguoiDung.setDiaChi(diaChi);
        nguoiDung.setQuyen(true);

        // Lưu vào database
        nguoiDungRepository.save(nguoiDung);
        
        System.out. println("✅ Đăng ký thành công:  " + tenTaiKhoan);
        return null;
    }
    
    /**
     * Đăng nhập
     */
    public User dangNhap(String tenTaiKhoan, String matKhau) {
        Optional<User> optional = nguoiDungRepository. findByTenTaiKhoanOrEmail(tenTaiKhoan, tenTaiKhoan);
        
        if (optional.isEmpty()) {
            System.out.println("❌ Tài khoản không tồn tại: " + tenTaiKhoan);
            return null;
        }
        
        User nguoiDung = optional. get();
        
        System.out.println("🔍 Debug Login:");
        System.out.println("   - Username input: " + tenTaiKhoan);
        System.out.println("   - Password input: " + matKhau);
        System.out. println("   - DB Password hash: " + nguoiDung.getMatKhau());
        System.out.println("   - Input hash: " + EncryptUtil.encrypt(matKhau));
        System.out.println("   - Account status (quyen): " + nguoiDung.getQuyen());
        
        // KIỂM TRA TÀI KHOẢN BỊ KHÓA
        if (! nguoiDung.getQuyen()) {
            System.out.println("❌ TÀI KHOẢN BỊ KHÓA!");
            return null;
        }
        // Verify password
        if (EncryptUtil.verify(matKhau, nguoiDung. getMatKhau())) {
            System.out.println("✅ Đăng nhập thành công: " + nguoiDung.getTenNguoiDung());
            return nguoiDung;
        } else {
            System. out.println("❌ Sai mật khẩu");
            return null;
        }
    }
    
    /**
     * Lấy thông tin người dùng
     */
    public Optional<User> layThongTin(String tenTaiKhoan) {
        return nguoiDungRepository.findByTenTaiKhoanOrEmail(tenTaiKhoan, tenTaiKhoan);
    }
}