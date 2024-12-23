package com.example.demo.controller;

import com.example.demo.model.DanhMuc;
import com.example.demo.service.DanhMucService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.ModelAttribute;

import java.util.List;

public abstract class BaseController {
    
    @Autowired
    protected DanhMucService danhMucService;
    
    @ModelAttribute("danhMucs")
    public List<DanhMuc> getDanhMucs() {
        return danhMucService.layTatCaDanhMuc();
    }
} 