package com.example.demo.controller;

import com.example.demo.model.NguoiDung;
import com.example.demo.model.SanPham;
import com.example.demo.model.TrangThaiDonHang;
import com.example.demo.service.DanhMucService;
import com.example.demo.service.DonHangService;
import com.example.demo.service.NguoiDungService;
import com.example.demo.service.SanPhamService;
import com.example.demo.service.SizeService;
import org.springframework.beans.factory.annotation.Autowired;
// import org.springframework.http.HttpStatus;
// import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
// import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
// import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import jakarta.servlet.http.HttpSession;
// import java.util.Map;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.util.StringUtils;
import com.example.demo.util.FileUploadUtil;
import com.example.demo.model.DanhMuc;
import com.example.demo.model.Size;
import java.io.File;
import java.math.BigDecimal;

@Controller
@RequestMapping("/admin")
public class AdminController extends BaseController {

    @Autowired
    private SanPhamService sanPhamService;

    @Autowired
    private DonHangService donHangService;

    @Autowired
    private NguoiDungService nguoiDungService;

    @Autowired
    private DanhMucService danhMucService;

    @Autowired
    private SizeService sizeService;

    @GetMapping
    public String adminHome(Model model, HttpSession session) {
        // Kiểm tra quyền admin
        NguoiDung nguoiDung = (NguoiDung) session.getAttribute("nguoiDung");
        if (nguoiDung == null || !"ADMIN".equals(nguoiDung.getRole())) {
            return "redirect:/dang-nhap";
        }
        
        // Thêm thống kê cho dashboard
        model.addAttribute("donHangMoi", donHangService.demDonHangMoi());
        model.addAttribute("tongSanPham", sanPhamService.demTongSanPham());
        model.addAttribute("tongNguoiDung", nguoiDungService.demTongNguoiDung());
        
        // Thống kê doanh thu
        model.addAttribute("doanhThuThang", donHangService.tinhDoanhThuThang());
        model.addAttribute("doanhThuNam", donHangService.tinhDoanhThuNam());
        model.addAttribute("thongKeTheoThang", donHangService.thongKeDoanhThuTheoThang());
        model.addAttribute("thongKeTheoNam", donHangService.thongKeDoanhThuTheoNam());
        
        return "admin/index";
    }

    @GetMapping("/san-pham")
    public String quanLySanPham(Model model, HttpSession session) {
        // Kiểm tra quyền admin
        NguoiDung nguoiDung = (NguoiDung) session.getAttribute("nguoiDung");
        if (nguoiDung == null || !"ADMIN".equals(nguoiDung.getRole())) {
            return "redirect:/dang-nhap";
        }
        model.addAttribute("danhSachSanPham", sanPhamService.layTatCaSanPham());
        model.addAttribute("danhMucs", danhMucService.layTatCaDanhMuc());
        model.addAttribute("danhSachSize", sizeService.layTatCaSize());
        return "admin/sanpham/index";
    }

    @GetMapping("/don-hang")
    public String quanLyDonHang(Model model, HttpSession session) {
        // Kiểm tra quyền admin
        NguoiDung nguoiDung = (NguoiDung) session.getAttribute("nguoiDung");
        if (nguoiDung == null || !"ADMIN".equals(nguoiDung.getRole())) {
            return "redirect:/dang-nhap";
        }
        model.addAttribute("danhSachDonHang", donHangService.layTatCaDonHang());
        return "admin/donhang/index";
    }

    @GetMapping("/nguoi-dung")
    public String quanLyNguoiDung(Model model, HttpSession session) {
        // Ki���m tra quyền admin
        NguoiDung nguoiDung = (NguoiDung) session.getAttribute("nguoiDung");
        if (nguoiDung == null || !"ADMIN".equals(nguoiDung.getRole())) {
            return "redirect:/dang-nhap";
        }
        model.addAttribute("danhSachNguoiDung", nguoiDungService.layTatCaNguoiDung());
        return "admin/nguoidung/index";
    }

    @PostMapping("/nguoi-dung/add")
    public String themNguoiDung(@ModelAttribute NguoiDung nguoiDung) {
        nguoiDungService.dangKy(nguoiDung);
        return "redirect:/admin/nguoi-dung";
    }

    @PostMapping("/nguoi-dung/update")
    public String capNhatNguoiDung(@ModelAttribute NguoiDung nguoiDung) {
        nguoiDungService.capNhatNguoiDung(nguoiDung);
        return "redirect:/admin/nguoi-dung";
    }

    @PostMapping("/nguoi-dung/delete/{id}")
    public String xoaNguoiDung(@PathVariable Long id) {
        nguoiDungService.xoaNguoiDung(id);
        return "redirect:/admin/nguoi-dung";
    }

    @PostMapping("/don-hang/{id}/status")
    public String capNhatTrangThaiDonHang(@PathVariable Long id,
                                         @RequestParam String status,
                                         HttpSession session,
                                         RedirectAttributes redirectAttributes) {
        NguoiDung nguoiDung = (NguoiDung) session.getAttribute("nguoiDung");
        if (nguoiDung == null || !"ADMIN".equals(nguoiDung.getRole())) {
            return "redirect:/dang-nhap";
        }

        try {
            TrangThaiDonHang trangThaiMoi = TrangThaiDonHang.valueOf(status);
            boolean success = donHangService.capNhatTrangThai(id, trangThaiMoi, true);
            if (success) {
                redirectAttributes.addFlashAttribute("successMessage", 
                    "Cập nhật trạng thái đơn hàng thành công!");
            } else {
                redirectAttributes.addFlashAttribute("errorMessage", 
                    "Không thể cập nhật trạng thái đơn hàng!");
            }
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("errorMessage", 
                "Trạng thái không hợp lệ!");
        }

        return "redirect:/admin/don-hang";
    }

    @PostMapping("/san-pham/add")
    public String themSanPham(@RequestParam("tenSanPham") String tenSanPham,
                             @RequestParam("danhMucId") Long danhMucId,
                             @RequestParam("sizeId") String sizeId,
                             @RequestParam("gia") BigDecimal gia,
                             @RequestParam("soLuong") Integer soLuong,
                             @RequestParam("moTa") String moTa,
                             @RequestParam("hinhAnh") MultipartFile hinhAnh,
                             RedirectAttributes redirectAttributes) {
        try {
            // Tạo đối tượng sản phẩm mới
            SanPham sanPham = new SanPham();
            sanPham.setTenSanPham(tenSanPham);
            sanPham.setGia(gia);
            sanPham.setSoLuong(soLuong);
            sanPham.setMoTa(moTa);

            // Set danh mục và size
            DanhMuc danhMuc = danhMucService.layDanhMucTheoId(danhMucId);
            Size size = sizeService.laySizeTheoId(sizeId);
            
            if (danhMuc == null || size == null) {
                redirectAttributes.addFlashAttribute("errorMessage", "Danh mục hoặc size không hợp lệ");
                return "redirect:/admin/san-pham";
            }
            
            sanPham.setDanhMuc(danhMuc);
            sanPham.setSize(size);

            // Xử lý upload hình ảnh
            if (!hinhAnh.isEmpty()) {
                String fileName = System.currentTimeMillis() + "_" + StringUtils.cleanPath(hinhAnh.getOriginalFilename());
                String uploadDir = "src/main/resources/static/images/products/";
                
                // Tạo thư mục nếu chưa tồn tại
                File directory = new File(uploadDir);
                if (!directory.exists()) {
                    directory.mkdirs();
                }
                
                FileUploadUtil.saveFile(uploadDir, fileName, hinhAnh);
                sanPham.setHinhAnh("/images/products/" + fileName);
            }

            // Lưu sản phẩm
            SanPham savedSanPham = sanPhamService.luuSanPham(sanPham);
            if (savedSanPham != null) {
                redirectAttributes.addFlashAttribute("successMessage", "Thêm sản phẩm thành công!");
            } else {
                redirectAttributes.addFlashAttribute("errorMessage", "Không thể lưu sản phẩm");
            }
        } catch (Exception e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("errorMessage", "Có lỗi xảy ra: " + e.getMessage());
        }
        return "redirect:/admin/san-pham";
    }

    @PostMapping("/san-pham/update")
    public String capNhatSanPham(@RequestParam("id") Long id,
                            @RequestParam("tenSanPham") String tenSanPham,
                            @RequestParam("danhMucId") Long danhMucId,
                            @RequestParam("sizeId") String sizeId,
                            @RequestParam("gia") BigDecimal gia,
                            @RequestParam("soLuong") Integer soLuong,
                            @RequestParam("moTa") String moTa,
                            @RequestParam(value = "hinhAnh", required = false) MultipartFile hinhAnh,
                            @RequestParam(value = "hinhAnhCu", required = false) String hinhAnhCu,
                            RedirectAttributes redirectAttributes) {
        try {
            // Lấy sản phẩm cần cập nhật
            SanPham sanPham = sanPhamService.laySanPhamTheoId(id);
            if (sanPham == null) {
                redirectAttributes.addFlashAttribute("errorMessage", "Không tìm thấy sản phẩm!");
                return "redirect:/admin/san-pham";
            }

            // Cập nhật thông tin cơ bản
            sanPham.setTenSanPham(tenSanPham);
            sanPham.setGia(gia);
            sanPham.setSoLuong(soLuong);
            sanPham.setMoTa(moTa);

            // Cập nhật danh mục và size
            DanhMuc danhMuc = danhMucService.layDanhMucTheoId(danhMucId);
            Size size = sizeService.laySizeTheoId(sizeId);
            
            if (danhMuc == null || size == null) {
                redirectAttributes.addFlashAttribute("errorMessage", "Danh mục hoặc size không hợp lệ");
                return "redirect:/admin/san-pham";
            }
            
            sanPham.setDanhMuc(danhMuc);
            sanPham.setSize(size);

            // Xử lý upload hình ảnh mới nếu có
            if (hinhAnh != null && !hinhAnh.isEmpty()) {
                String fileName = System.currentTimeMillis() + "_" + StringUtils.cleanPath(hinhAnh.getOriginalFilename());
                String uploadDir = "src/main/resources/static/images/products/";
                
                // Tạo thư mục nếu chưa tồn tại
                File directory = new File(uploadDir);
                if (!directory.exists()) {
                    directory.mkdirs();
                }
                
                // Xóa file ảnh cũ nếu có
                if (hinhAnhCu != null && !hinhAnhCu.isEmpty()) {
                    String oldFilePath = "src/main/resources/static" + hinhAnhCu;
                    FileUploadUtil.deleteFile(oldFilePath);
                }
                
                // Lưu file mới
                FileUploadUtil.saveFile(uploadDir, fileName, hinhAnh);
                sanPham.setHinhAnh("/images/products/" + fileName);
            }

            // Lưu sản phẩm
            SanPham updatedSanPham = sanPhamService.luuSanPham(sanPham);
            if (updatedSanPham != null) {
                redirectAttributes.addFlashAttribute("successMessage", "Cập nhật sản phẩm thành công!");
            } else {
                redirectAttributes.addFlashAttribute("errorMessage", "Không thể cập nhật sản phẩm");
            }
        } catch (Exception e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("errorMessage", "Có lỗi xảy ra: " + e.getMessage());
        }
        return "redirect:/admin/san-pham";
    }

    @PostMapping("/san-pham/delete/{id}")
    public String xoaSanPham(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            SanPham sanPham = sanPhamService.laySanPhamTheoId(id);
            if (sanPham != null) {
                // Xóa file ảnh cũ nếu có
                if (sanPham.getHinhAnh() != null) {
                    String filePath = "src/main/resources/static" + sanPham.getHinhAnh();
                    FileUploadUtil.deleteFile(filePath);
                }
                sanPhamService.xoaSanPham(id);
                redirectAttributes.addFlashAttribute("successMessage", "Xóa sản phẩm thành công!");
            }
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Có lỗi xảy ra: " + e.getMessage());
        }
        return "redirect:/admin/san-pham";
    }

    @GetMapping("/danh-muc")
    public String quanLyDanhMuc(Model model, HttpSession session) {
        // Kiểm tra quyền admin
        NguoiDung nguoiDung = (NguoiDung) session.getAttribute("nguoiDung");
        if (nguoiDung == null || !"ADMIN".equals(nguoiDung.getRole())) {
            return "redirect:/dang-nhap";
        }
        model.addAttribute("danhSachDanhMuc", danhMucService.layTatCaDanhMuc());
        return "admin/danhmuc/index";
    }

    @PostMapping("/danh-muc/add")
    public String themDanhMuc(@RequestParam("tenDanhMuc") String tenDanhMuc,
                             RedirectAttributes redirectAttributes) {
        try {
            DanhMuc danhMuc = new DanhMuc();
            danhMuc.setTenDanhMuc(tenDanhMuc);
            danhMucService.luuDanhMuc(danhMuc);
            redirectAttributes.addFlashAttribute("successMessage", "Thêm danh mục thành công!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Có lỗi xảy ra: " + e.getMessage());
        }
        return "redirect:/admin/danh-muc";
    }

    @PostMapping("/danh-muc/update")
    public String capNhatDanhMuc(@RequestParam("id") Long id,
                                @RequestParam("tenDanhMuc") String tenDanhMuc,
                                RedirectAttributes redirectAttributes) {
        try {
            DanhMuc danhMuc = danhMucService.layDanhMucTheoId(id);
            if (danhMuc == null) {
                redirectAttributes.addFlashAttribute("errorMessage", "Không tìm thấy danh mục!");
                return "redirect:/admin/danh-muc";
            }
            danhMuc.setTenDanhMuc(tenDanhMuc);
            danhMucService.luuDanhMuc(danhMuc);
            redirectAttributes.addFlashAttribute("successMessage", "Cập nhật danh mục thành công!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Có lỗi xảy ra: " + e.getMessage());
        }
        return "redirect:/admin/danh-muc";
    }

    @PostMapping("/danh-muc/delete/{id}")
    public String xoaDanhMuc(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            DanhMuc danhMuc = danhMucService.layDanhMucTheoId(id);
            if (danhMuc == null) {
                redirectAttributes.addFlashAttribute("errorMessage", "Không tìm thấy danh mục!");
                return "redirect:/admin/danh-muc";
            }
            
            // Kiểm tra xem danh mục có sản phẩm không
            if (!danhMuc.getSanPhams().isEmpty()) {
                redirectAttributes.addFlashAttribute("errorMessage", 
                    "Không thể xóa danh mục đang có sản phẩm!");
                return "redirect:/admin/danh-muc";
            }
            
            danhMucService.xoaDanhMuc(id);
            redirectAttributes.addFlashAttribute("successMessage", "Xóa danh mục thành công!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Có lỗi xảy ra: " + e.getMessage());
        }
        return "redirect:/admin/danh-muc";
    }
} 