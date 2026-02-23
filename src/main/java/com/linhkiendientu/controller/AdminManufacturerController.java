package com.linhkiendientu.controller;

import com.linhkiendientu.model.Admin;
import com.linhkiendientu.model.Manufacturer;
import com.linhkiendientu.repository.ManufacturerRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/admin/manufacturers")
public class AdminManufacturerController {

    @Autowired
    private ManufacturerRepository manufacturerRepository;

    // Kiểm tra admin
    private boolean checkAdmin(HttpSession session) {
        Admin admin = (Admin) session.getAttribute("admin");
        return admin != null;
    }

    // Danh sách nhà sản xuất
    @GetMapping
    public String listManufacturers(
            @RequestParam(value = "page", defaultValue = "0") int page,
            HttpSession session,
            Model model) {

        if (!checkAdmin(session)) {
            return "redirect:/admin/auth/login?error=please_login";
        }

        System.out. println("╔═══════════════════════════════════════════╗");
        System.out.println("║       ADMIN - NHÀ SẢN XUẤT                ║");
        System.out. println("╚═══════════════════════════════════════════╝");

        Admin admin = (Admin) session.getAttribute("admin");
        Pageable pageable = PageRequest.of(page, 10, Sort.by("maNSX").descending());
        Page<Manufacturer> manufacturers = manufacturerRepository.findAll(pageable);

        System.out.println("🏭 Tổng nhà sản xuất: " + manufacturers. getTotalElements());
        System.out.println("═══════════════════════════════════════════\n");

        model.addAttribute("admin", admin);
        model.addAttribute("manufacturers", manufacturers);
        model.addAttribute("currentPage", page);

        return "admin/manufacturers";
    }

    // Form thêm nhà sản xuất
    @GetMapping("/add")
    public String showAddForm(HttpSession session, Model model) {
        if (!checkAdmin(session)) {
            return "redirect:/admin/auth/login?error=please_login";
        }

        Admin admin = (Admin) session.getAttribute("admin");
        model.addAttribute("admin", admin);
        model.addAttribute("manufacturer", new Manufacturer());
        model.addAttribute("action", "add");

        return "admin/manufacturer-form";
    }

    // Xử lý thêm nhà sản xuất
    @PostMapping("/add")
    public String addManufacturer(
            @RequestParam("tenNSX") String tenNSX,
            HttpSession session) {

        if (!checkAdmin(session)) {
            return "redirect:/admin/auth/login?error=please_login";
        }

        System.out.println("╔═══════════════════════════════════════════╗");
        System.out.println("║       ADMIN - THÊM NHÀ SẢN XUẤT           ║");
        System.out.println("╚═══════════════════════════════════════════╝");
        System.out.println("🏭 Tên NSX: " + tenNSX);

        try {
            Manufacturer manufacturer = new Manufacturer();
            manufacturer.setTenNSX(tenNSX);
            manufacturerRepository.save(manufacturer);

            System.out.println("✅ Thêm thành công!");
            System. out.println("═══════════════════════════════════════════\n");

            return "redirect:/admin/manufacturers?success=added";

        } catch (Exception e) {
            System.err. println("❌ Lỗi: " + e.getMessage());
            return "redirect:/admin/manufacturers/add?error=add_failed";
        }
    }

    // Form sửa nhà sản xuất
    @GetMapping("/edit/{id}")
    public String showEditForm(
            @PathVariable("id") Integer id,
            HttpSession session,
            Model model) {

        if (!checkAdmin(session)) {
            return "redirect:/admin/auth/login?error=please_login";
        }

        Manufacturer manufacturer = manufacturerRepository. findById(id).orElse(null);
        if (manufacturer == null) {
            return "redirect:/admin/manufacturers?error=not_found";
        }

        Admin admin = (Admin) session.getAttribute("admin");
        model.addAttribute("admin", admin);
        model.addAttribute("manufacturer", manufacturer);
        model.addAttribute("action", "edit");

        return "admin/manufacturer-form";
    }

    // Xử lý sửa nhà sản xuất
    @PostMapping("/edit/{id}")
    public String editManufacturer(
            @PathVariable("id") Integer id,
            @RequestParam("tenNSX") String tenNSX,
            HttpSession session) {

        if (!checkAdmin(session)) {
            return "redirect:/admin/auth/login?error=please_login";
        }

        System.out.println("╔═══════════════════════════════════════════╗");
        System.out.println("║       ADMIN - SỬA NHÀ SẢN XUẤT            ║");
        System.out.println("╚═══════════════════════════════════════════╝");
        System.out.println("🏭 ID: " + id);
        System.out.println("📝 Tên mới: " + tenNSX);

        try {
            Manufacturer manufacturer = manufacturerRepository.findById(id).orElse(null);
            if (manufacturer == null) {
                return "redirect:/admin/manufacturers?error=not_found";
            }

            manufacturer.setTenNSX(tenNSX);
            manufacturerRepository.save(manufacturer);

            System.out.println("✅ Cập nhật thành công!");
            System. out.println("═══════════════════════════════════════════\n");

            return "redirect:/admin/manufacturers?success=updated";

        } catch (Exception e) {
            System.err. println("❌ Lỗi: " + e.getMessage());
            return "redirect:/admin/manufacturers/edit/" + id + "?error=update_failed";
        }
    }

    // Xóa nhà sản xuất
    @PostMapping("/delete/{id}")
    public String deleteManufacturer(
            @PathVariable("id") Integer id,
            HttpSession session) {

        if (!checkAdmin(session)) {
            return "redirect:/admin/auth/login?error=please_login";
        }

        System.out.println("╔═══════════════════════════════════════════╗");
        System.out.println("║       ADMIN - XÓA NHÀ SẢN XUẤT            ║");
        System.out.println("╚═══════════════════════════════════════════╝");
        System.out.println("🏭 ID: " + id);

        try {
            Manufacturer manufacturer = manufacturerRepository.findById(id).orElse(null);
            if (manufacturer == null) {
                return "redirect:/admin/manufacturers?error=not_found";
            }

            // Kiểm tra có sản phẩm nào đang dùng NSX này không
            if (manufacturer.getListSanPham() != null && !manufacturer.getListSanPham().isEmpty()) {
                System.out.println("❌ Không thể xóa!  Còn " + manufacturer.getListSanPham().size() + " sản phẩm của NSX này");
                return "redirect:/admin/manufacturers?error=has_products";
            }

            manufacturerRepository.deleteById(id);

            System.out.println("✅ Xóa thành công!");
            System. out.println("═══════════════════════════════════════════\n");

            return "redirect:/admin/manufacturers?success=deleted";

        } catch (Exception e) {
            System.err. println("❌ Lỗi: " + e.getMessage());
            return "redirect:/admin/manufacturers?error=delete_failed";
        }
    }
}