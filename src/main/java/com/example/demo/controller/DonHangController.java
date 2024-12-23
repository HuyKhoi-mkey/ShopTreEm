package com.example.demo.controller;

import com.example.demo.model.*;
import com.example.demo.service.DonHangService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import jakarta.servlet.http.HttpSession;
import java.time.LocalDateTime;

@Controller
@RequestMapping("/don-hang")
public class DonHangController extends BaseController {

    @Autowired
    private DonHangService donHangService;

    @GetMapping
    public String danhSachDonHang(Model model, HttpSession session) {
        NguoiDung nguoiDung = (NguoiDung) session.getAttribute("nguoiDung");
        if (nguoiDung == null) {
            return "redirect:/dang-nhap";
        }
        model.addAttribute("donHangs", donHangService.layDonHangTheoNguoiDung(nguoiDung.getId()));
        return "donhang/list";
    }

    @PostMapping("/huy/{id}")
    public String huyDonHang(@PathVariable Long id, HttpSession session) {
        NguoiDung nguoiDung = (NguoiDung) session.getAttribute("nguoiDung");
        if (nguoiDung == null) {
            return "redirect:/dang-nhap";
        }

        donHangService.huyDonHang(id, nguoiDung.getId());
        return "redirect:/don-hang";
    }

    @GetMapping("/thanh-toan")
    public String showCheckoutPage(Model model, HttpSession session) {
        // Kiểm tra đăng nhập
        NguoiDung nguoiDung = (NguoiDung) session.getAttribute("nguoiDung");
        if (nguoiDung == null) {
            return "redirect:/dang-nhap";
        }

        // Lấy giỏ hàng
        GioHang cart = (GioHang) session.getAttribute("cart");
        if (cart == null || cart.getDanhSachSanPham().isEmpty()) {
            return "redirect:/cart";
        }

        model.addAttribute("cart", cart);
        model.addAttribute("nguoiDung", nguoiDung);
        return "donhang/thanhtoan";
    }

    @PostMapping("/thanh-toan")
    public String processCheckout(HttpSession session, RedirectAttributes redirectAttributes) {
        try {
            // Kiểm tra đăng nhập
            NguoiDung nguoiDung = (NguoiDung) session.getAttribute("nguoiDung");
            if (nguoiDung == null) {
                return "redirect:/dang-nhap";
            }

            // Lấy giỏ hàng
            GioHang cart = (GioHang) session.getAttribute("cart");
            if (cart == null || cart.getDanhSachSanPham().isEmpty()) {
                return "redirect:/cart";
            }

            // Tạo đơn hàng mới
            DonHang donHang = new DonHang();
            donHang.setNguoiDung(nguoiDung);
            donHang.setNgayDat(LocalDateTime.now());
            donHang.setTongTien(cart.getTongTien());
            donHang.setTrangThai(TrangThaiDonHang.CHO_XAC_NHAN);

            // Thêm chi tiết đơn hàng
            for (ChiTietGioHang item : cart.getDanhSachSanPham()) {
                ChiTietDonHang chiTiet = new ChiTietDonHang();
                chiTiet.setDonHang(donHang);
                chiTiet.setSanPham(item.getSanPham());
                chiTiet.setSoLuong(item.getSoLuong());
                chiTiet.setDonGia(item.getDonGia());
                chiTiet.setSize(item.getSize());
                donHang.getChiTietDonHangs().add(chiTiet);
            }

            // Lưu đơn hàng
            donHangService.luuDonHang(donHang);

            // Xóa giỏ hàng
            session.removeAttribute("cart");

            redirectAttributes.addFlashAttribute("successMessage", 
                "Đặt hàng thành công! Mã đơn hàng của bạn là: #" + donHang.getId());
            return "redirect:/don-hang/" + donHang.getId();

        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", 
                "Có lỗi xảy ra khi đặt hàng: " + e.getMessage());
            return "redirect:/thanh-toan";
        }
    }

    @GetMapping("/{id}")
    public String chiTietDonHang(@PathVariable Long id, Model model, HttpSession session) {
        // Kiểm tra đăng nhập
        NguoiDung nguoiDung = (NguoiDung) session.getAttribute("nguoiDung");
        if (nguoiDung == null) {
            return "redirect:/dang-nhap";
        }

        // Lấy thông tin đơn hàng
        DonHang donHang = donHangService.layDonHangTheoId(id);
        if (donHang == null) {
            return "redirect:/don-hang";
        }

        // Kiểm tra quyền xem đơn hàng
        if (!nguoiDung.getRole().equals("ADMIN") && !donHang.getNguoiDung().getId().equals(nguoiDung.getId())) {
            return "redirect:/don-hang";
        }

        model.addAttribute("donHang", donHang);
        return "donhang/chitiet";
    }
} 