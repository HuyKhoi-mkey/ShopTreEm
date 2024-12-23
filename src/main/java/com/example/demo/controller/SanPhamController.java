package com.example.demo.controller;

import com.example.demo.model.SanPham;
import com.example.demo.model.SanPhamSize;
import com.example.demo.service.SanPhamService;
import com.example.demo.service.SizeService;
import com.example.demo.service.SanPhamSizeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/san-pham")
public class SanPhamController extends BaseController {

    @Autowired
    private SanPhamService sanPhamService;

    @Autowired
    private SizeService sizeService;

    @Autowired
    private SanPhamSizeService sanPhamSizeService;

    @GetMapping("/{id}")
    public String chiTietSanPham(@PathVariable Long id, Model model) {
        SanPham sanPham = sanPhamService.laySanPhamTheoId(id);
        if (sanPham == null) {
            return "redirect:/";
        }
        model.addAttribute("sanPham", sanPham);
        model.addAttribute("sanPhamSizes", sanPhamSizeService.laySizesTheoSanPham(id));
        return "sanpham/chitiet";
    }
} 