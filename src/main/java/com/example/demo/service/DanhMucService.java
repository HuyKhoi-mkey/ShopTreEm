package com.example.demo.service;

import com.example.demo.model.DanhMuc;
import com.example.demo.repository.DanhMucRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class DanhMucService {
    
    @Autowired
    private DanhMucRepository danhMucRepository;
    
    public List<DanhMuc> layTatCaDanhMuc() {
        return danhMucRepository.findAll();
    }
    
    public DanhMuc layDanhMucTheoId(Long id) {
        return danhMucRepository.findById(id).orElse(null);
    }
    
    public DanhMuc luuDanhMuc(DanhMuc danhMuc) {
        return danhMucRepository.save(danhMuc);
    }
    
    public void xoaDanhMuc(Long id) {
        danhMucRepository.deleteById(id);
    }
} 