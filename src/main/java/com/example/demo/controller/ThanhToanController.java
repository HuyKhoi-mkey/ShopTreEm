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
@RequestMapping("/thanh-toan")
public class ThanhToanController extends BaseController {

    @Autowired
    private DonHangService donHangService;

    @GetMapping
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
        return "thanh-toan/index";
    }

    @PostMapping
    public String processCheckout(@RequestParam String fullName,
                            @RequestParam String phone,
                            @RequestParam String email,
                            @RequestParam String address,
                            @RequestParam(required = false) String note,
                            @RequestParam String paymentMethod,
                            HttpSession session,
                            RedirectAttributes redirectAttributes) {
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

            // Cập nhật thông tin giao hàng
            nguoiDung.setFullName(fullName);
            nguoiDung.setPhone(phone);
            nguoiDung.setEmail(email);
            nguoiDung.setAddress(address);

            // Tạo đơn hàng mới
            DonHang donHang = new DonHang();
            donHang.setNguoiDung(nguoiDung);
            donHang.setNgayDat(LocalDateTime.now());
            donHang.setTongTien(cart.getTongTien());
            donHang.setTrangThai(TrangThaiDonHang.CHO_XAC_NHAN);
            donHang.setGhiChu(note);
            donHang.setPhuongThucThanhToan(paymentMethod);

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

            String successMessage = "Đặt hàng thành công! Mã đơn hàng của bạn là: #" + donHang.getId();
            if ("BANKING".equals(paymentMethod)) {
                successMessage += "\nVui lòng chuyển khoản theo thông tin đã cung cấp.";
            }
            redirectAttributes.addFlashAttribute("successMessage", successMessage);
            return "redirect:/don-hang/" + donHang.getId();

        } catch (Exception e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("errorMessage", 
                "Có lỗi xảy ra khi đặt hàng: " + e.getMessage());
            return "redirect:/thanh-toan";
        }
    }
} 