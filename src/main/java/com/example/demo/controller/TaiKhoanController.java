package com.example.demo.controller;

import com.example.demo.model.NguoiDung;
import com.example.demo.service.NguoiDungService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import jakarta.servlet.http.HttpSession;

@Controller
public class TaiKhoanController {

    @Autowired
    private NguoiDungService nguoiDungService;
    
    @GetMapping("/dang-nhap")
    public String loginForm(Model model, @RequestParam(required = false) String error) {
        if (error != null) {
            model.addAttribute("error", "Sai tên đăng nhập hoặc mật khẩu");
        }
        return "taikhoan/dangnhap";
    }
    
    @PostMapping("/dang-nhap")
    public String login(@RequestParam String username, 
                       @RequestParam String password,
                       HttpSession session,
                       Model model) {
        NguoiDung nguoiDung = nguoiDungService.timTheoUsername(username);
        if (nguoiDung != null && nguoiDung.getPassword().equals(password)) {
            session.setAttribute("nguoiDung", nguoiDung);
            return "redirect:/";
        }
        return "redirect:/dang-nhap?error=true";
    }
    
    @GetMapping("/dang-ky")
    public String showRegisterForm(Model model) {
        if (!model.containsAttribute("nguoiDung")) {
            model.addAttribute("nguoiDung", new NguoiDung());
        }
        return "taikhoan/dangky";
    }
    
    @PostMapping("/dang-ky")
    public String processRegister(@RequestParam String username,
                                @RequestParam String password,
                                @RequestParam String fullName,
                                @RequestParam String email,
                                @RequestParam String phone,
                                @RequestParam(required = false) String address,
                                Model model) {
        try {
            NguoiDung nguoiDung = new NguoiDung();
            nguoiDung.setUsername(username);
            nguoiDung.setPassword(password);
            nguoiDung.setFullName(fullName);
            nguoiDung.setEmail(email);
            nguoiDung.setPhone(phone);
            nguoiDung.setAddress(address);
            
            NguoiDung result = nguoiDungService.dangKy(nguoiDung);
            if (result == null) {
                model.addAttribute("error", "Tên đăng nhập đã tồn tại");
                return "taikhoan/dangky";
            }
            return "redirect:/dang-nhap?success=true";
        } catch (RuntimeException e) {
            model.addAttribute("error", e.getMessage());
            return "taikhoan/dangky";
        }
    }
    
    @GetMapping("/dang-xuat")
    public String logout(HttpSession session) {
        session.removeAttribute("nguoiDung");
        return "redirect:/";
    }
} 