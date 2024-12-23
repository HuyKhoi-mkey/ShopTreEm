package com.example.demo.controller;

import com.example.demo.model.GioHang;
import com.example.demo.model.SanPham;
import com.example.demo.model.SanPhamSize;
import com.example.demo.service.SanPhamService;
import com.example.demo.service.SanPhamSizeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import jakarta.servlet.http.HttpSession;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/cart")
public class GioHangController extends BaseController {

    @Autowired
    private SanPhamService sanPhamService;

    @Autowired
    private SanPhamSizeService sanPhamSizeService;

    @GetMapping
    public String viewCart(Model model, HttpSession session) {
        GioHang cart = getOrCreateCart(session);
        model.addAttribute("cart", cart);
        return "cart/index";
    }

    @PostMapping("/add/{id}")
    public String addToCart(@PathVariable Long id, 
                           @RequestParam(defaultValue = "1") Integer quantity,
                           @RequestParam String size,
                           HttpSession session,
                           RedirectAttributes redirectAttributes) {
        try {
            SanPhamSize sanPhamSize = sanPhamSizeService.laySanPhamSize(id, size);
            if (sanPhamSize != null && sanPhamSize.getSoLuong() >= quantity) {
                GioHang cart = getOrCreateCart(session);
                cart.themSanPham(sanPhamSize.getSanPham(), quantity, size, sanPhamSize.getGia());
                session.setAttribute("cart", cart);
                redirectAttributes.addFlashAttribute("successMessage", "Đã thêm sản phẩm vào giỏ hàng!");
            } else {
                redirectAttributes.addFlashAttribute("errorMessage", "Số lượng sản phẩm không đủ!");
            }
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Có lỗi xảy ra: " + e.getMessage());
        }
        return "redirect:/cart";
    }

    @PostMapping("/update/{id}")
    public String updateQuantity(@PathVariable Long id,
                               @RequestParam Integer quantity,
                               HttpSession session) {
        GioHang cart = getOrCreateCart(session);
        cart.capNhatSoLuong(id, quantity);
        session.setAttribute("cart", cart);
        return "redirect:/cart";
    }

    @PostMapping("/remove/{id}")
    public String removeFromCart(@PathVariable Long id, HttpSession session) {
        GioHang cart = getOrCreateCart(session);
        cart.xoaSanPham(id);
        session.setAttribute("cart", cart);
        return "redirect:/cart";
    }

    private GioHang getOrCreateCart(HttpSession session) {
        GioHang cart = (GioHang) session.getAttribute("cart");
        if (cart == null) {
            cart = new GioHang();
            session.setAttribute("cart", cart);
        }
        return cart;
    }
} 