package com.example.demo.controller;

import com.example.demo.service.DanhMucService;
import com.example.demo.service.SanPhamService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class TrangChuController {

    @Autowired
    private SanPhamService sanPhamService;
    
    @Autowired
    private DanhMucService danhMucService;

    @GetMapping("/trang-chu")
    public String home(Model model) {
        model.addAttribute("danhMucs", danhMucService.layTatCaDanhMuc());
        model.addAttribute("sanPhams", sanPhamService.layTatCaSanPham());
        return "home/index";
    }
} 