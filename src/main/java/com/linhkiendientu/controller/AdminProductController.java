package com.linhkiendientu. controller;

import com.linhkiendientu.model.Admin;
import com.linhkiendientu.model.Category;
import com.linhkiendientu.model.Manufacturer;
import com.linhkiendientu.model.Product;
import com.linhkiendientu.repository.*;
import com.linhkiendientu.service.ImageService;
import jakarta.servlet.http.HttpSession;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

@Controller
@RequestMapping("/admin/products")
public class AdminProductController {

    @Autowired
    private ProductRepository sanPhamRepository;

    @Autowired
    private CategoryRepository categoryRepository;

    @Autowired
    private ManufacturerRepository manufacturerRepository;

    @Autowired
    private ImageService imageService;

    // Kiểm tra admin
    private boolean checkAdmin(HttpSession session) {
        Admin admin = (Admin) session.getAttribute("admin");
        return admin != null;
    }

    // Danh sách sản phẩm
    @GetMapping
    public String listProducts(
            @RequestParam(value = "page", defaultValue = "0") int page,
            @RequestParam(value = "keyword", required = false) String keyword,
            @RequestParam(value = "categoryId", required = false) Integer categoryId,
            @RequestParam(value = "manufacturerId", required = false) Integer manufacturerId,
            @RequestParam(value = "sort", required = false) String sort,
            HttpSession session,
            Model model) {

        if (!checkAdmin(session)) {
            return "redirect:/admin/auth/login? error=please_login";
        }

        System.out.println("╔═══════════════════════════════════════════╗");
        System.out. println("║       ADMIN - DANH SÁCH SẢN PHẨM          ║");
        System.out.println("╚═══════════════════════════════════════════╝");

        Admin admin = (Admin) session.getAttribute("admin");
        
        // Xử lý sort
        Sort sortOrder;
        if ("price_asc".equals(sort)) {
            sortOrder = Sort.by("donGia").ascending();
            System.out.println("📊 Sort: Giá tăng dần");
        } else if ("price_desc".equals(sort)) {
            sortOrder = Sort.by("donGia").descending();
            System.out.println("📊 Sort: Giá giảm dần");
            System.out.println("📊 Sort: Giá giảm dần");
            System.out.println("📊 Sort Order: " + sortOrder);
        } else {
            sortOrder = Sort.by("maSanPham").descending();
        }
        
        Pageable pageable = PageRequest.of(page, 10, sortOrder);

        Page<Product> products;
        
        // Logic filter phức tạp
        boolean hasKeyword = keyword != null && !keyword.isEmpty();
        boolean hasCategory = categoryId != null;
        boolean hasManufacturer = manufacturerId != null;
        
        if (hasKeyword && hasCategory && hasManufacturer) {
            // Search + Loại + NSX
            products = sanPhamRepository.findByTenSanPhamContainingAndLoaiSanPham_MaLoaiSanPhamAndNhaSanXuat_MaNSX(
                keyword, categoryId, manufacturerId, pageable
            );
            System.out.println("🔍 Search:  " + keyword + " | Loại: " + categoryId + " | NSX: " + manufacturerId);
            
        } else if (hasKeyword && hasCategory) {
            // Search + Loại
            products = sanPhamRepository.findByTenSanPhamContainingAndLoaiSanPham_MaLoaiSanPham(
                keyword, categoryId, pageable
            );
            System.out.println("🔍 Search: " + keyword + " | Loại: " + categoryId);
            
        } else if (hasKeyword && hasManufacturer) {
            // Search + NSX
            products = sanPhamRepository.findByTenSanPhamContainingAndNhaSanXuat_MaNSX(
                keyword, manufacturerId, pageable
            );
            System.out.println("🔍 Search: " + keyword + " | NSX:  " + manufacturerId);
            
        } else if (hasCategory && hasManufacturer) {
            // Loại + NSX
            products = sanPhamRepository.findByLoaiSanPham_MaLoaiSanPhamAndNhaSanXuat_MaNSX(
                categoryId, manufacturerId, pageable
            );
            System.out.println("📂 Loại: " + categoryId + " | NSX: " + manufacturerId);
            
        } else if (hasKeyword) {
            // Chỉ Search
            products = sanPhamRepository.findByTenSanPhamContaining(keyword, pageable);
            System.out.println("🔍 Search: " + keyword);
            
        } else if (hasCategory) {
            // Chỉ Loại
            products = sanPhamRepository.findByLoaiSanPham_MaLoaiSanPham(categoryId, pageable);
            System.out.println("📂 Loại:  " + categoryId);
            
        } else if (hasManufacturer) {
            // Chỉ NSX
            products = sanPhamRepository.findByNhaSanXuat_MaNSX(manufacturerId, pageable);
            System.out.println("🏭 NSX: " + manufacturerId);
            
        } else {
            // Tất cả
            products = sanPhamRepository.findAll(pageable);
        }

        System.out.println("📦 Tổng sản phẩm: " + products. getTotalElements());
        System.out.println("═══════════════════════════════════════════\n");
        
        List<Category> categories = categoryRepository.findAll();
        List<Manufacturer> manufacturers = manufacturerRepository.findAll();

        model.addAttribute("admin", admin);
        model.addAttribute("products", products);
        model.addAttribute("categories", categories);
        model.addAttribute("manufacturers", manufacturers);
        model.addAttribute("keyword", keyword);
        model.addAttribute("currentCategoryId", categoryId);
        model.addAttribute("currentManufacturerId", manufacturerId);
        model.addAttribute("currentSort", sort);
        model.addAttribute("currentPage", page);

        return "admin/products";
    }

    // Trang thêm sản phẩm
    @GetMapping("/add")
    public String showAddForm(HttpSession session, Model model) {
        if (!checkAdmin(session)) {
            return "redirect:/admin/auth/login?error=please_login";
        }

        Admin admin = (Admin) session.getAttribute("admin");
        model.addAttribute("admin", admin);
        
        List<Category> categories = categoryRepository.findAll();
        List<Manufacturer> manufacturers = manufacturerRepository.findAll();
        
        model.addAttribute("categories", categories);
        model.addAttribute("manufacturers", manufacturers);
        
        // ✅ DEBUG
        System.out.println("📂 Số loại SP:  " + categories.size());
        System.out.println("🏭 Số NSX: " + manufacturers.size());

        return "admin/product-add";
    }

    // Xử lý thêm sản phẩm
    @PostMapping("/add")
    public String addProduct(
            @RequestParam("tenSanPham") String tenSanPham,
            @RequestParam("donGia") Long donGia,
            @RequestParam(value = "maLoaiSanPham", required = false) Integer maLoaiSanPham,
            @RequestParam(value = "maNSX", required = false) Integer maNSX,
            @RequestParam(value = "moTa", required = false) String moTa,
            @RequestParam(value = "hinhAnh", required = false) MultipartFile hinhAnh,
            HttpSession session,
            Model model) {

        if (!checkAdmin(session)) {
            return "redirect:/admin/auth/login?error=please_login";
        }

        System.out.println("╔═══════════════════════════════════════════╗");
        System.out.println("║         ADMIN - THÊM SẢN PHẨM             ║");
        System.out.println("╚═══════════════════════════════════════════╝");
        System.out.println("📦 Tên:  " + tenSanPham);
        System.out.println("💰 Giá: " + donGia);
        System.out.println("📂 Loại SP: " + maLoaiSanPham);
        System.out.println("🏭 NSX: " + maNSX);

        try {
            Product sanPham = new Product();
            sanPham.setTenSanPham(tenSanPham);
            sanPham.setDonGia(donGia);
            sanPham.setMoTa(moTa);

            // Set loại sản phẩm
            if (maLoaiSanPham != null) {
                categoryRepository.findById(maLoaiSanPham)
                        .ifPresent(sanPham::setLoaiSanPham);
            }

            // Set nhà sản xuất
            if (maNSX != null) {
                manufacturerRepository.findById(maNSX)
                        .ifPresent(sanPham::setNhaSanXuat);
            }

            // Upload ảnh
            if (hinhAnh != null && !hinhAnh.isEmpty()) {
                String fileName = imageService.saveImage(hinhAnh);
                sanPham.setHinhAnh(fileName);
                System.out.println("🖼️ Ảnh: " + fileName);
            }

            sanPhamRepository.save(sanPham);

            System.out.println("✅ Thêm sản phẩm thành công!");
            System.out.println("═══════════════════════════════════════════\n");

            return "redirect:/admin/products? success=add";

        } catch (Exception e) {
            System.err.println("❌ Lỗi: " + e.getMessage());
            e.printStackTrace();

            model.addAttribute("error", "Có lỗi xảy ra khi thêm sản phẩm!");
            model.addAttribute("categories", categoryRepository.findAll());
            model. addAttribute("manufacturers", manufacturerRepository.findAll());
            return "admin/product-add";
        }
    }

    // Trang sửa sản phẩm
    @GetMapping("/edit/{id}")
    public String showEditForm(
            @PathVariable("id") Integer id,
            HttpSession session,
            Model model) {

        if (!checkAdmin(session)) {
            return "redirect:/admin/auth/login?error=please_login";
        }

        Product sanPham = sanPhamRepository.findById(id).orElse(null);
        if (sanPham == null) {
            return "redirect:/admin/products?error=not_found";
        }

        Admin admin = (Admin) session.getAttribute("admin");
        model.addAttribute("admin", admin);
        model.addAttribute("sanPham", sanPham);
        
        List<Category> categories = categoryRepository.findAll();
        List<Manufacturer> manufacturers = manufacturerRepository.findAll();
        
        model. addAttribute("categories", categories);
        model.addAttribute("manufacturers", manufacturers);
       
        System.out.println("📂 Số loại SP: " + categories.size());
        System.out.println("🏭 Số NSX:  " + manufacturers.size());

        return "admin/product-edit";
    }

    // Xử lý sửa sản phẩm
    @PostMapping("/edit/{id}")
    public String editProduct(
            @PathVariable("id") Integer id,
            @RequestParam("tenSanPham") String tenSanPham,
            @RequestParam("donGia") Long donGia,
            @RequestParam(value = "maLoaiSanPham", required = false) Integer maLoaiSanPham,
            @RequestParam(value = "maNSX", required = false) Integer maNSX,
            @RequestParam(value = "moTa", required = false) String moTa,
            @RequestParam(value = "hinhAnh", required = false) MultipartFile hinhAnh,
            HttpSession session,
            Model model) {

        if (!checkAdmin(session)) {
            return "redirect:/admin/auth/login? error=please_login";
        }

        System.out.println("╔═══════════════════════════════════════════╗");
        System.out. println("║         ADMIN - SỬA SẢN PHẨM              ║");
        System.out.println("╚═══════════════════════════════════════════╝");
        System.out.println("📦 ID: " + id);
        System.out.println("📂 Loại SP: " + maLoaiSanPham);
        System. out.println("🏭 NSX: " + maNSX);

        try {
            Product sanPham = sanPhamRepository.findById(id).orElse(null);
            if (sanPham == null) {
                return "redirect:/admin/products?error=not_found";
            }

            sanPham.setTenSanPham(tenSanPham);
            sanPham.setDonGia(donGia);
            sanPham.setMoTa(moTa);

            // Update loại sản phẩm
            if (maLoaiSanPham != null) {
                categoryRepository.findById(maLoaiSanPham)
                        .ifPresent(sanPham::setLoaiSanPham);
            } else {
                sanPham. setLoaiSanPham(null);
            }

            // Update nhà sản xuất
            if (maNSX != null) {
                manufacturerRepository.findById(maNSX)
                        .ifPresent(sanPham::setNhaSanXuat);
            } else {
                sanPham.setNhaSanXuat(null);
            }

            // Upload ảnh mới nếu có
            if (hinhAnh != null && !hinhAnh.isEmpty()) {
                // Xóa ảnh cũ trước
                String oldImage = sanPham.getHinhAnh();
                if (oldImage != null && !oldImage. isEmpty()) {
                    imageService. deleteImage(oldImage);
                    System.out.println("🗑️ Đã xóa ảnh cũ:  " + oldImage);
                }
                
                // Lưu ảnh mới
                String fileName = imageService.saveImage(hinhAnh);
                sanPham.setHinhAnh(fileName);
                System.out.println("🖼️ Ảnh mới:  " + fileName);
            }

            sanPhamRepository. save(sanPham);

            System.out.println("✅ Sửa sản phẩm thành công!");
            System.out.println("═══════════════════════════════════════════\n");

            return "redirect:/admin/products? success=edit";

        } catch (Exception e) {
            System.err.println("❌ Lỗi: " + e.getMessage());
            e.printStackTrace();
            model.addAttribute("error", "Có lỗi xảy ra khi sửa sản phẩm!");
            return "admin/product-edit";
        }
    }

    // Xóa sản phẩm
    @GetMapping("/delete/{id}")
    public String deleteProduct(
            @PathVariable("id") Integer id,
            HttpSession session) {

        if (!checkAdmin(session)) {
            return "redirect:/admin/auth/login?error=please_login";
        }

        System.out.println("╔═══════════════════════════════════════════╗");
        System.out.println("║         ADMIN - XÓA SẢN PHẨM              ║");
        System.out.println("╚═══════════════════════════════════════════╝");
        System.out.println("📦 ID: " + id);

        try {
            // Xóa ảnh trước khi xóa sản phẩm
            Product sanPham = sanPhamRepository.findById(id).orElse(null);
            if (sanPham != null && sanPham.getHinhAnh() != null) {
                imageService.deleteImage(sanPham.getHinhAnh());
            }
            
            sanPhamRepository.deleteById(id);
            System.out.println("✅ Xóa sản phẩm thành công!");
        } catch (Exception e) {
            System.err.println("❌ Lỗi:  " + e.getMessage());
            return "redirect:/admin/products?error=delete_failed";
        }

        System.out.println("═══════════════════════════════════════════\n");
        return "redirect:/admin/products?success=delete";
    }
}