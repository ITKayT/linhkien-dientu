package com.linhkiendientu.controller;

import com.linhkiendientu.model.Admin;
import com.linhkiendientu.model.Category;
import com.linhkiendientu.repository.CategoryRepository;
import com.linhkiendientu.repository.ProductRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org. springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/admin/categories")
public class AdminCategoryController {

    @Autowired
    private CategoryRepository categoryRepository;
    
    @Autowired
    private ProductRepository productRepository;

    // Kiểm tra admin
    private boolean checkAdmin(HttpSession session) {
        Admin admin = (Admin) session.getAttribute("admin");
        return admin != null;
    }

    // Danh sách loại sản phẩm
    @GetMapping
    public String listCategories(
            @RequestParam(value = "page", defaultValue = "0") int page,
            HttpSession session,
            Model model) {

        if (!checkAdmin(session)) {
            return "redirect:/admin/auth/login?error=please_login";
        }

        System.out.println("╔═══════════════════════════════════════════╗");
        System.out.println("║       ADMIN - LOẠI SẢN PHẨM               ║");
        System.out.println("╚═══════════════════════════════════════════╝");

        Admin admin = (Admin) session.getAttribute("admin");
        Pageable pageable = PageRequest. of(page, 10, Sort.by("maLoaiSanPham").descending());
        Page<Category> categories = categoryRepository.findAll(pageable);

        System.out.println("📂 Tổng loại sản phẩm:  " + categories.getTotalElements());
        System.out.println("═══════════════════════════════════════════\n");

        model.addAttribute("admin", admin);
        model.addAttribute("categories", categories);
        model.addAttribute("currentPage", page);

        return "admin/categories";
    }

    // Form thêm loại sản phẩm
    @GetMapping("/add")
    public String showAddForm(HttpSession session, Model model) {
        if (!checkAdmin(session)) {
            return "redirect:/admin/auth/login?error=please_login";
        }

        Admin admin = (Admin) session.getAttribute("admin");
        model.addAttribute("admin", admin);
        model.addAttribute("category", new Category());
        model.addAttribute("action", "add");

        return "admin/category-form";
    }

    // Xử lý thêm loại sản phẩm
    @PostMapping("/add")
    public String addCategory(
            @RequestParam("tenLoaiSanPham") String tenLoaiSanPham,
            HttpSession session) {

        if (!checkAdmin(session)) {
            return "redirect:/admin/auth/login?error=please_login";
        }

        System.out.println("╔═══════════════════════════════════════════╗");
        System.out.println("║       ADMIN - THÊM LOẠI SẢN PHẨM          ║");
        System.out.println("╚═══════════════════════════════════════════╝");
        System.out.println("📂 Tên loại:  " + tenLoaiSanPham);

        try {
            Category category = new Category();
            category.setTenLoaiSanPham(tenLoaiSanPham);
            categoryRepository.save(category);

            System.out.println("✅ Thêm thành công!");
            System.out.println("═══════════════════════════════════════════\n");

            return "redirect:/admin/categories? success=added";

        } catch (Exception e) {
            System.err.println("❌ Lỗi: " + e. getMessage());
            return "redirect:/admin/categories/add?error=add_failed";
        }
    }

    // Form sửa loại sản phẩm
    @GetMapping("/edit/{id}")
    public String showEditForm(
            @PathVariable("id") Integer id,
            HttpSession session,
            Model model) {

        if (!checkAdmin(session)) {
            return "redirect:/admin/auth/login?error=please_login";
        }

        Category category = categoryRepository.findById(id).orElse(null);
        if (category == null) {
            return "redirect:/admin/categories?error=not_found";
        }

        Admin admin = (Admin) session.getAttribute("admin");
        model.addAttribute("admin", admin);
        model.addAttribute("category", category);
        model.addAttribute("action", "edit");

        return "admin/category-form";
    }

    // Xử lý sửa loại sản phẩm
    @PostMapping("/edit/{id}")
    public String editCategory(
            @PathVariable("id") Integer id,
            @RequestParam("tenLoaiSanPham") String tenLoaiSanPham,
            HttpSession session) {

        if (!checkAdmin(session)) {
            return "redirect:/admin/auth/login?error=please_login";
        }

        System.out.println("╔═══════════════════════════════════════════╗");
        System.out.println("║       ADMIN - SỬA LOẠI SẢN PHẨM           ║");
        System.out.println("╚═══════════════════════════════════════════╝");
        System.out.println("📂 ID:  " + id);
        System.out.println("📝 Tên mới: " + tenLoaiSanPham);

        try {
            Category category = categoryRepository. findById(id).orElse(null);
            if (category == null) {
                return "redirect:/admin/categories?error=not_found";
            }

            category.setTenLoaiSanPham(tenLoaiSanPham);
            categoryRepository.save(category);

            System.out.println("✅ Cập nhật thành công!");
            System.out. println("═══════════════════════════════════════════\n");

            return "redirect:/admin/categories?success=updated";

        } catch (Exception e) {
            System.err.println("❌ Lỗi: " + e.getMessage());
            return "redirect:/admin/categories/edit/" + id + "? error=update_failed";
        }
    }

    // Xóa loại sản phẩm
    @PostMapping("/delete/{id}")
    public String deleteCategory(
            @PathVariable("id") Integer id,
            HttpSession session) {

        if (!checkAdmin(session)) {
            return "redirect:/admin/auth/login?error=please_login";
        }

        System.out.println("╔═══════════════════════════════════════════╗");
        System.out.println("║       ADMIN - XÓA LOẠI SẢN PHẨM           ║");
        System.out.println("╚═══════════════════════════════════════════╝");
        System.out.println("📂 ID: " + id);

        try {
            Category category = categoryRepository.findById(id).orElse(null);
            if (category == null) {
                return "redirect:/admin/categories?error=not_found";
            }

            // Kiểm tra xem có sản phẩm nào đang dùng loại này không
            long productCount = productRepository.findByLoaiSanPham_MaLoaiSanPham(id, Pageable.unpaged()).getTotalElements();
            
            if (productCount > 0) {
                System.out. println("❌ Không thể xóa!  Còn " + productCount + " sản phẩm thuộc loại này");
                return "redirect:/admin/categories?error=has_products";
            }

            categoryRepository.deleteById(id);

            System. out.println("✅ Xóa thành công!");
            System.out.println("═══════════════════════════════════════════\n");

            return "redirect:/admin/categories? success=deleted";

        } catch (Exception e) {
            System.err.println("❌ Lỗi: " + e.getMessage());
            return "redirect:/admin/categories? error=delete_failed";
        }
    }
}