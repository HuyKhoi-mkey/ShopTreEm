package com.example.demo.controller;

import com.example.demo.model.DanhMuc;
import com.example.demo.service.DanhMucService;
import com.example.demo.service.SanPhamService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/danh-muc")
public class DanhMucController extends BaseController {

    @Autowired
    private DanhMucService danhMucService;

    @Autowired
    private SanPhamService sanPhamService;

    @GetMapping("/{id}")
    public String xemDanhMuc(@PathVariable Long id, Model model) {
        DanhMuc danhMuc = danhMucService.layDanhMucTheoId(id);
        if (danhMuc == null) {
            return "redirect:/";
        }
        model.addAttribute("danhMuc", danhMuc);
        model.addAttribute("sanPhams", sanPhamService.laySanPhamTheoDanhMuc(id));
        return "danhmuc/index";
    }
} 